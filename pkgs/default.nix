self: super: with self.lib; {
  inherit (self.python3Packages) bloom ros-license-toolkit;

  cargo-ament-build = self.python3Packages.cargo-ament-build;

  colcon = with self.python3Packages; colcon-core.withExtensions [
    colcon-argcomplete
    colcon-bash
    colcon-cmake
    colcon-core
    colcon-defaults
    colcon-devtools
    colcon-library-path
    colcon-metadata
    colcon-mixin
    colcon-notification
    colcon-output
    colcon-package-information
    colcon-package-selection
    colcon-parallel-executor
    colcon-python-setup-py
    colcon-recursive-crawl
    colcon-ros
    colcon-test-result
    colcon-zsh
  ];

  # Festival is not available in nixpkgs, but packages in audio_common
  # (which depend on festoval) are useful even without it. This
  # placeholder allows building these packages.
  festival-stub = null;

  gz-cmake_2 = self.callPackage ./gazebo/gz-cmake/2.nix { };
  gz-cmake_3 = self.callPackage ./gazebo/gz-cmake/3.nix { };

  gz-math_6 = self.callPackage ./gazebo/gz-math/6.nix { };
  gz-math_7 = self.callPackage ./gazebo/gz-math/7.nix { };

  gz-utils_1 = self.callPackage ./gazebo/gz-utils/1.nix { };
  gz-utils_2 = self.callPackage ./gazebo/gz-utils/2.nix { };

  geographiclib = self.callPackage ./geographiclib { };

  ignition = {
    cmake2 = self.callPackage ./ignition/cmake { };
    cmake = self.ignition.cmake2;

    common4 = self.callPackage ./ignition/common { };
    common = self.ignition.common4;

    fuel-tools7 = self.callPackage ./ignition/fuel-tools { };
    fuel-tools = self.ignition.fuel-tools7;

    math6 = self.callPackage ./ignition/math { };
    math = self.ignition.math6;

    msgs8 = self.callPackage ./ignition/msgs { };
    msgs = self.ignition.msgs8;

    tools = self.callPackage ./ignition/tools { };

    transport11 = self.callPackage ./ignition/transport {
      commitHash = "65ea51fccccf011b2a418dd68d4a24f7f7dddc82";
      srcHash = "sha256-plCLjLrG4s7JbO9SDElWkHYypzkS5KtyLb8xm5zl/R0=";
      version = "11.4.1git";
    };
    transport = self.ignition.transport11;

    utils1 = self.callPackage ./ignition/utils { };
    utils = self.ignition.utils1;
  };

  # dartsim (via gz-dartsim-vendor / gz-physics-vendor) assumes ODE is built
  # with double precision (as it is on Ubuntu); nixpkgs' ode defaults to
  # single precision, which breaks Eigen::Vector3d(contact.normal) in
  # dartsim/src/GzCollisionDetector.cc with a float[4]-to-double mismatch.
  ode = super.ode.overrideAttrs ({
    configureFlags ? [], ...
  }: {
    configureFlags = configureFlags ++ [ "--enable-double-precision" ];
  });

  # Needs unsecure freeimage. We want Gazebo to use gz-gz-ogre-next-vendor
  ogre1_9 = null;

  openni2 = self.callPackage ./openni2 { };

  pythonPackagesExtensions = super.pythonPackagesExtensions ++ [
    (pyFinal: pyPrev: {
      bloom = pyFinal.callPackage ./bloom { };

      # Dependency of vcs2l. setuptools-rust runs unprefixed strip, which cross
      # toolchains don't provide.
      # TODO: Remove when fixed in nixpkgs.
      breezy = pyPrev.breezy.overrideAttrs ({
        preBuild ? "", ...
      }: self.lib.optionalAttrs (self.stdenv.buildPlatform != self.stdenv.hostPlatform) {
        preBuild = preBuild + ''
          mkdir -p "$TMPDIR/strip-bin"
          ln -s "$(command -v "$STRIP")" "$TMPDIR/strip-bin/strip"
          export PATH="$TMPDIR/strip-bin:$PATH"
        '';
      });

      catkin-tools = pyFinal.callPackage ./catkin-tools { };

      cargo-ament-build = pyFinal.callPackage ./cargo-ament-build { };

      colcon-alias = pyFinal.callPackage ./colcon/alias.nix { };

      colcon-argcomplete = pyFinal.callPackage ./colcon/argcomplete.nix { };

      colcon-bash = pyFinal.callPackage ./colcon/bash.nix { };

      colcon-cargo = pyFinal.callPackage ./colcon/cargo.nix { };

      colcon-clean = pyFinal.callPackage ./colcon/clean.nix { };

      colcon-cmake = pyFinal.callPackage ./colcon/cmake.nix { };

      colcon-core = pyFinal.callPackage ./colcon/core.nix {
        # Newer setuptools result in colcon not supporting --symlink-install.
        # See https://github.com/colcon/colcon-core/pull/735
        setuptools = pyFinal.setuptools_79;
      };

      colcon-defaults = pyFinal.callPackage ./colcon/defaults.nix { };

      colcon-devtools = pyFinal.callPackage ./colcon/devtools.nix { };

      colcon-library-path = pyFinal.callPackage ./colcon/library-path.nix { };

      colcon-meson = pyFinal.callPackage ./colcon/meson.nix { };

      colcon-metadata = pyFinal.callPackage ./colcon/metadata.nix { };

      colcon-mixin = pyFinal.callPackage ./colcon/mixin.nix { };

      colcon-notification = pyFinal.callPackage ./colcon/notification.nix { };

      colcon-output = pyFinal.callPackage ./colcon/output.nix { };

      colcon-package-information = pyFinal.callPackage ./colcon/package-information.nix { };

      colcon-package-selection = pyFinal.callPackage ./colcon/package-selection.nix { };

      colcon-parallel-executor = pyFinal.callPackage ./colcon/parallel-executor.nix { };

      colcon-pkg-config = pyFinal.callPackage ./colcon/pkg-config.nix { };

      colcon-python-setup-py = pyFinal.callPackage ./colcon/python-setup-py.nix { setuptools = pyFinal.setuptools_79; };

      colcon-recursive-crawl = pyFinal.callPackage ./colcon/recursive-crawl.nix { };

      colcon-rerun = pyFinal.callPackage ./colcon/rerun.nix { };

      colcon-ros = pyFinal.callPackage ./colcon/ros.nix { };

      colcon-ros-cargo = pyFinal.callPackage ./colcon/ros-cargo.nix { };

      colcon-test-result = pyFinal.callPackage ./colcon/test-result.nix { };

      colcon-zsh = pyFinal.callPackage ./colcon/zsh.nix { };

      empy_3 = pyPrev.empy.overrideAttrs ({
        pname, ...
      }: rec {
        version = "3.3.4";
        src = pyFinal.fetchPypi {
          inherit pname version;
          hash = "sha256-c6xJeFtgFHnfTqGKfHm8EwSop8NMArlHLPEgauiPAbM=";
        };
      });

      # TODO: Remove once nixpkgs lttng-tools includes this fix
      lttng = pyPrev.lttng.overrideAttrs ({
        patches ? [], ...
      }: {
        patches = patches ++ [
          # Replace removed Python 2 C API macros for SWIG 4.5.0 compatibility
          (self.fetchpatch2 {
            url = "https://github.com/lttng/lttng-tools/commit/ad0db2cb3e7b1b0e5106de5c2ba1947f2264f908.patch?full_index=1";
            hash = "sha256-CBo7q5J7rjYmDK5OhxxhzrACoTMVSAXY7cqh7ADQWzk=";
          })
        ];
      });

      pyqt5 = pyPrev.pyqt5.overrideAttrs ({
        patches ? [], ...
      }: {
        patches = patches ++ [ (self.fetchpatch {
          url = "https://aur.archlinux.org/cgit/aur.git/plain/restore-sip4-support.patch?h=python-pyqt5-sip4&id=6e712e6c588d550a1a6f83c1b37c2c9135aae6ba";
          hash = "sha256-NfMe/EK1Uj88S82xZSm+A6js3PK9mlgsaci/kinlsy8=";
        }) ];
      });

      ros-license-toolkit = pyFinal.callPackage ./ros-license-toolkit { };

      rosdep = pyFinal.callPackage ./rosdep { };

      rosdistro = pyFinal.callPackage ./rosdistro { };

      rosinstall-generator = pyFinal.callPackage ./rosinstall-generator { };

      rospkg = pyFinal.callPackage ./rospkg { };

      setuptools_79 = pyPrev.setuptools.overrideAttrs ({
        pname, src, postPatch, ...
      }: let
        version = "79.0.1";
      in {
        inherit version;
        src = self.fetchFromGitHub {
          owner = "pypa";
          repo = "setuptools";
          tag = "v${version}";
          hash = "sha256-6Gv8R0nlSSz0IL8kD6uPU9MeheGTF1OpdzU7BoApRtk=";
        };
        # Fix pythonMetadataCheckPhase error
        postPatch = postPatch + ''
          substituteInPlace setup.cfg \
            --replace-fail "tag_build = .post" "" \
            --replace-fail "tag_date = 1" ""
        '';
      });

      vcstools = pyFinal.callPackage ./vcstools { };
    })
  ];

  sdformat_9 = self.callPackage ./sdformat/9.nix { };
  sdformat_12 = self.callPackage ./sdformat/12.nix { };
  sdformat_13 = self.callPackage ./sdformat/13.nix { };
  sdformat = self.sdformat_9;

  superflore = self.python3Packages.callPackage ./superflore { };

  pclWithQt5 = self.pcl.override {
    qt6 = self.qt5;
    vtk = self.vtkWithQt5;
  };
  pclWithQt6 = self.pcl.override {
    vtk = self.vtkWithQt6;
  };

  vtkWithQt5 = self.vtk.overrideAttrs ({
    cmakeFlags ? [], nativeBuildInputs ? [], propagatedBuildInputs ? [], ...
  }: {
    cmakeFlags = cmakeFlags ++ [
      "-DVTK_GROUP_ENABLE_Qt=YES"
      "-DVTK_QT_VERSION=5"
    ];
    propagatedBuildInputs = propagatedBuildInputs ++ [
      self.qt5.qtbase
      self.qt5.qttools
    ];
    nativeBuildInputs = nativeBuildInputs ++ [
      self.qt5.wrapQtAppsHook
      self.ninja
    ];
  });
  # TODO: Remove after https://github.com/NixOS/nixpkgs/pull/536748 is
  # merged and available in this overlay.
  vtkWithQt6 = super.vtkWithQt6.overrideAttrs ({
    propagatedBuildInputs ? [], ...
  }: {
    propagatedBuildInputs = propagatedBuildInputs ++ [
      self.qt6.qttools
    ];
  });
} // super.lib.optionalAttrs super.stdenv.hostPlatform.isDarwin {
  # lttng is not available on Darwin and ROS packages depending it
  # fail to evaluate. If set to null, packages like tracetools can
  # deal with that, because their CMakeLists.txt contains:
  # if(WIN32 OR APPLE OR ANDROID OR BSD) set(DISABLED_DEFAULT ON) ...
  lttng-tools = null;
  lttng-ust = null;
}
