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
  - deps/qtermwidget.bst
  - deps/layer-shell-qt.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-x11.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DUPDATE_TRANSLATIONS=OFF
    -DBUILD_TESTS=OFF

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
    url: https://github.com/lxqt/qterminal.git
    ref: c7a6ae2cb565cedd782f6bde4c8bce7cf9d2c1d8
