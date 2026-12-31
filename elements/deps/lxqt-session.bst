kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - junctions/freedesktop-sdk.bst:components/grep.bst
  - deps/lxqt2-build-tools.bst
  - deps/qttools.bst
  - junctions/freedesktop-sdk.bst:components/perl-yaml-tiny.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xorgproto.bst

depends:
  - deps/qtbase.bst
  - deps/kwindowsystem.bst
  - deps/liblxqt.bst
  - deps/qtxdg-tools.bst
  - deps/layer-shell-qt.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-x11.bst
  - junctions/freedesktop-sdk.bst:components/procps.bst
  - junctions/freedesktop-sdk.bst:components/xdg-user-dirs.bst
  - junctions/freedesktop-sdk.bst:components/systemd-libs.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DUPDATE_TRANSLATIONS=OFF
    -DWITH_LIBUDEV=ON

public:
  bst:
    split-rules:
      devel:
        - /usr/include/**
        - /usr/lib/**/cmake/**
        - /usr/share/cmake/**
        - /usr/lib/pkgconfig/**
        - /usr/share/pkgconfig/**
        - /usr/lib/*.a
      runtime:
        - /**

sources:
  - kind: git_repo
    url: https://github.com/lxqt/lxqt-session.git
    ref: 75d51343d129e40f168c326f45cf46cd7c034283
