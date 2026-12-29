#!/usr/bin/env nix-shell
#! nix-shell -i bash --pure  -I nixpkgs=. --packages nix findutils
# shellcheck shell=bash
set -euo pipefail

system=${1:-aarch64-darwin}

for distro in $(find distros -mindepth 1 -maxdepth 1 -type d -not -name '*-*' -printf '%f\n'); do
    if [[ $(nix-instantiate --eval --raw -A stdenv.hostPlatform.system) != "$system" ]]; then
        # TODO: We have IFD in zenoh-cpp-vendor, which causes eval
        # failure in these distros. See
        # https://github.com/lopsided98/nix-ros-overlay/pull/912
        [[ $distro = lyrical ]] && continue
        [[ $distro = rolling ]] && continue
    fi
    # Use buildEnv, because exec_depends are not propagated. Evaluating just the
    # metapackages would not evaluate them.
    for pkg in ros-base desktop; do
        (
            set -x
            # shellcheck disable=SC2016
            nix-instantiate --argstr system "$system" --argstr distro "$distro" --argstr pkg "$pkg" \
                -E '{ system, distro, pkg }: let ros = (import ./. { inherit system; }).rosPackages.${distro}; in ros.buildEnv { paths = [ ros.${pkg} ]; }'
        )
    done
done

# Local Variables:
# sh-shell: bash
# End:
