#!/usr/bin/env nix-shell
#!nix-shell -i python3 -p "python3.withPackages (p: [ p.pyyaml ])"
"""Check nixos entries in rosdep against nix-ros-overlay and fix the bad ones.

Attributes from rosdep/{base,python}.yaml that don't evaluate cleanly are
handled as follows:

  renamed   nixpkgs names a replacement => the attribute is replaced
  missing   the attribute doesn't exist or was removed from nixpkgs => the
            nixos entry is set to null, i.e. "not available" (REP 111); an
            empty list would mean that nothing needs to be installed
  other     anything else (broken, insecure, warning in a dependency, bad only
            in some ROS distros, ...) => only reported

Without a rosdistro worktree, the version from flake.lock is only checked.

Exit status is 0 if there is nothing left to fix, 1 if some problems remain
(with --dry-run, if there are any problems) and 2 on failure. With
--ignore-other, "other" problems are still reported, but don't count.
"""

import argparse
import json
import os
import re
import subprocess
import sys
import tempfile
import threading
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass, replace
from functools import cache
from pathlib import Path

import yaml

OVERLAY_ROOT = Path(__file__).resolve().parents[2]
# Attributes such as qt5or6 differ between distros: check one with Qt 5 and one with Qt 6
DISTROS = ["jazzy", "rolling"]
MISSING = "attribute does not exist"
WARNING = "evaluation warning: "

# @RESOLVED@ distinguishes problems of the attribute itself from problems that
# appear only when instantiating it (meta checks, dependencies).
NIX_EXPR = r"""
{ root, system }:
let
  pkgs = import (/. + root) { inherit system; config.allowUnfree = true; };
  inherit (pkgs) lib;
in
{
  check = distro: attr:
    let
      # Same lookup as in the generated ROS packages
      scope = pkgs // pkgs.rosPackages.${distro};
      value = lib.attrByPath (lib.splitString "." attr) (throw "MISSING") scope;
    in
    # null is a placeholder in the overlay
    if value == null || lib.isDerivation value then
      builtins.trace "@RESOLVED@" (value.drvPath or null)
    else if builtins.isString value then
      throw value # nixpkgs alias with a forgotten throw
    else
      throw "attribute is not a derivation";
}
""".replace("MISSING", MISSING)

# How nixpkgs announces replacements. "Consider using" is too weak to match.
REPLACEMENT_RE = re.compile(
    r"(?:(?:renamed|moved) to(?:/replaced by)?|replaced (?:by|with)|in favou?r of"
    r"|(?<!consider )(?<!can )\buse)\s+(?:the\s+)?"
    r"(?:['‘`\"“]([\w.+-]+)['’`\"”]|([\w.+-]+) instead)",
    re.IGNORECASE,
)
REMOVED_RE = re.compile(r"\bremoved\b|\bno longer (available|supported|provided)\b", re.IGNORECASE)
# Generic advice on overriding nixpkgs checks
ADVICE_RE = re.compile(r"\n\s*(a\) To temp|You can install it anyway|See also https://nixos).*", re.DOTALL)


@dataclass
class Result:
    kind: str  # ok, renamed, missing, other
    message: str = ""
    own: bool = True  # False if the problem is in a dependency or only in some distros
    replacement: str = ""


def nix_string(s):
    """Return s as a Nix string literal."""
    return json.dumps(str(s), ensure_ascii=False).replace("$", r"\$")


def split_output(output):
    """Split nix's output into messages: warnings, traces and errors."""
    return re.split(r"^(?=evaluation warning: |trace: |warning: |\s*error:)", output, flags=re.M)


class Evaluator:
    """Evaluates attributes in nix repl processes, one per thread."""

    def __init__(self, system):
        self.expr = f"({NIX_EXPR}) {{ root = {nix_string(OVERLAY_ROOT)}; system = {nix_string(system)}; }}"
        self.local = threading.local()
        # Parallel REPLs would destroy user's REPL history, which is stored here
        self.data_home = tempfile.TemporaryDirectory(prefix="check-rosdep-", ignore_cleanup_errors=True)

    def nix(self, command):
        """Run a command in the current thread's nix repl and return its output."""
        if not hasattr(self.local, "repl"):
            # It exits on its own once we exit, because its stdin gets closed
            self.local.repl = subprocess.Popen(
                ["nix", "--extra-experimental-features", "nix-command flakes", "repl", "--impure",
                 "--expr", self.expr],
                env=os.environ | {"NIX_DATA_HOME": self.data_home.name},
                stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
            )  # fmt: skip
        repl = self.local.repl
        print(command, '"@END@"', sep="\n", file=repl.stdin, flush=True)
        output = ""
        for line in repl.stdout:
            line = re.sub(r"\x1b\[[\d;]*m", "", line)  # remove colors
            if line == '"@END@"\n':
                return output
            output += line
        raise RuntimeError(f"nix repl exited unexpectedly:\n{output}")

    def evaluate_in(self, distro, attr):
        """Evaluate attr as seen by packages of the given ROS distro."""
        messages = split_output(self.nix(f"check {nix_string(distro)} {nix_string(attr)}"))
        warnings = [m.removeprefix(WARNING).strip() for m in messages if m.startswith(WARNING)]
        if warnings:
            # Nix prints each warning only once; reload to see it again next time
            self.nix(":r")
        # The last error is the actual one, the others start the trace
        if (error := messages[-1].strip()).startswith("error:"):
            message = ADVICE_RE.sub("", error.removeprefix("error:").strip())
            # An error not mentioning the attribute or its set is about a dependency
            own = "trace: @RESOLVED@\n" not in messages and (
                message == MISSING or any(part in message for part in attr.split("."))
            )
            gone = own and (message == MISSING or REMOVED_RE.search(message))
            return Result("missing" if gone else "other", message, own)
        if warnings:
            # The value of the expression follows the last warning
            warnings = [re.sub(r'\n("/nix/store/.*"|null)$', "", w) for w in warnings]
            # A warning not mentioning the attribute is about a dependency
            name = re.escape(attr.rpartition(".")[2])
            own_warnings = [w for w in warnings if re.search(rf"(?<![\w-]){name}(?![\w-])", w)]
            return Result("other", "\n".join(own_warnings or warnings), own=bool(own_warnings))
        return Result("ok")

    @cache
    def evaluate(self, attr):
        """Evaluate attr in all DISTROS and combine the results."""
        results = [self.evaluate_in(d, attr) for d in DISTROS]
        if all(r == results[0] for r in results):
            return results[0]
        bad = [f"{d}: {r.message}" for d, r in zip(DISTROS, results) if r.kind != "ok"]
        return Result("other", "\n".join(bad), own=False)

    def find_replacement(self, attr, seen=()):
        """Follow replacements suggested by nixpkgs to an attribute that is ok."""
        result = self.evaluate(attr)
        if result.kind == "ok":
            return attr
        if not result.own or attr in seen:
            return None
        scope = attr.rpartition(".")[0]
        for m in REPLACEMENT_RE.finditer(result.message):
            name = (m[1] or m[2]).rstrip(".").removeprefix("pkgs.")
            # Aliases in package sets usually mention names without the set
            for candidate in [f"{scope}.{name}"] * bool(scope) + [name]:
                if found := self.find_replacement(candidate, (*seen, attr)):
                    return found
        return None

    def judge(self, attr):
        """Evaluate attr and if it is bad, try to find its replacement."""
        result = self.evaluate(attr)
        if result.kind == "ok" or not result.own:
            return result
        if new := self.find_replacement(attr):
            return replace(result, kind="renamed", replacement=new)
        return result


def find_nixos_entries(text):
    """Yield (YAML nodes of packages, range of lines) of nixos entries."""
    for key, rule in yaml.compose(text, Loader=yaml.SafeLoader).value:
        for os_key, value in rule.value:
            if os_key.value != "nixos" or value.tag == "tag:yaml.org,2002:null":
                continue
            if not isinstance(value, yaml.SequenceNode):
                print(f"Skipping {key.value}: not a list of packages", file=sys.stderr)
                continue
            last = value.end_mark.line + bool(value.flow_style)
            yield value.value, (os_key.start_mark.line, last)


def fix_entries(text, entries, results, keep_missing):
    """Return (text with fixed entries, number of replaced attributes, number of entries set to null)."""
    lines = text.splitlines(keepends=True)
    replaced = nulled = 0
    # Go backwards to not invalidate positions of the preceding entries
    for nodes, (start, end) in reversed(entries):
        if not keep_missing and any(results[n.value].kind == "missing" for n in nodes):
            lines[start:end] = ["  nixos: null\n"]
            nulled += 1
            continue
        for node in reversed(nodes):
            if new := results[node.value].replacement:
                line, start_col, end_col = node.start_mark.line, node.start_mark.column, node.end_mark.column
                lines[line] = lines[line][:start_col] + new + lines[line][end_col:]
                replaced += 1
    return "".join(lines), replaced, nulled


def print_report(results, keep_missing):
    """Print problematic attributes grouped by kind."""
    for kind in ("renamed", "missing", "other"):
        selected = {a: r for a, r in results.items() if r.kind == kind}
        print(f"\n{kind.capitalize()} attributes: {len(selected)}")
        for attr, r in selected.items():
            print(f"  {attr}" + (f" -> {r.replacement}" if r.replacement else ""))
            details = r.message.splitlines()
            if kind == "missing" and keep_missing:
                details.append("NOT set to null")
            for line in details:
                print(f"      {line.strip()}")


def locked_rosdistro():
    """Return the store path of rosdistro from flake.lock."""
    lock = json.loads((OVERLAY_ROOT / "flake.lock").read_text())
    locked = json.dumps(json.dumps(lock["nodes"]["rosdistro"]["locked"]))
    p = subprocess.run(
        ["nix", "--extra-experimental-features", "nix-command flakes", "eval", "--raw",
         "--expr", f"(builtins.fetchTree (builtins.fromJSON {locked})).outPath"],
        stdout=subprocess.PIPE, text=True, check=True,
    )  # fmt: skip
    return Path(p.stdout)


def main():
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter
    )
    parser.add_argument("rosdistro", type=Path, nargs="?",
                        help="rosdistro worktree to check and update "
                        "(default: the one from flake.lock, implies --dry-run)")  # fmt: skip
    parser.add_argument("--system", default="x86_64-linux", help="default: %(default)s")
    parser.add_argument("-n", "--dry-run", action="store_true", help="only report problems")
    parser.add_argument("--keep-missing", action="store_true", help="don't set entries with missing attributes to null")
    parser.add_argument("--ignore-other", action="store_true",
                        help="don't let 'other' problems affect the exit status")  # fmt: skip
    parser.add_argument("-j", "--jobs", type=int, default=max(1, (os.cpu_count() or 2) // 2),
                        help="number of parallel evaluations (default: %(default)s)")  # fmt: skip
    args = parser.parse_args()
    if args.rosdistro is None:
        args.rosdistro = locked_rosdistro()
        args.dry_run = True  # the store is read-only

    files = [args.rosdistro / "rosdep" / f for f in ("base.yaml", "python.yaml")]
    if missing := [str(f) for f in files if not f.is_file()]:
        parser.error(f"not found: {', '.join(missing)}")
    rosdep_yaml = {f: f.read_text(encoding="utf-8") for f in files}
    entries = {f: list(find_nixos_entries(text)) for f, text in rosdep_yaml.items()}
    attrs = sorted({n.value for es in entries.values() for nodes, _ in es for n in nodes})

    evaluator = Evaluator(args.system)
    # With a broken setup, all attributes would look bad
    if (hello := evaluator.evaluate("hello")).kind != "ok":
        print(f"Cannot evaluate 'hello':\n{hello.message}", file=sys.stderr)
        return 2

    print(f"Evaluating {len(attrs)} attributes", file=sys.stderr)
    with ThreadPoolExecutor(args.jobs) as pool:
        results = {}
        for attr, result in zip(attrs, pool.map(evaluator.judge, attrs)):
            results[attr] = result
            if sys.stderr.isatty():
                end = "\n" if len(results) == len(attrs) else ""
                # \033[K clears the rest of the previous, possibly longer, line
                print(f"\r{len(results)}/{len(attrs)} {attr}\033[K", end=end, file=sys.stderr, flush=True)

    replaced = nulled = 0
    for file, text in rosdep_yaml.items():
        new_text, n_replaced, n_nulled = fix_entries(text, entries[file], results, args.keep_missing)
        replaced += n_replaced
        nulled += n_nulled
        if not args.dry_run:
            file.write_text(new_text, encoding="utf-8")

    print_report(results, args.keep_missing)
    print(f"\n{'Would replace' if args.dry_run else 'Replaced'} {replaced} attributes, "
          f"set {nulled} entries to null")  # fmt: skip

    unfixed = set() if args.ignore_other else {"other"}
    if args.dry_run or args.keep_missing:
        unfixed.add("missing")
    if args.dry_run:
        unfixed.add("renamed")
    return 1 if any(r.kind in unfixed for r in results.values()) else 0


if __name__ == "__main__":
    sys.exit(main())
