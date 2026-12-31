kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xorgproto.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xcb.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - junctions/freedesktop-sdk.bst:components/grep.bst
  - junctions/freedesktop-sdk.bst:components/perl-yaml-tiny.bst
  - deps/lxqt2-build-tools.bst
  - deps/qttools.bst

depends:
  - deps/qtbase.bst
  - deps/qtsvg.bst
  - deps/libqtxdg.bst
  - deps/kwindowsystem.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-x11.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xscrnsaver.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DBUILD_BACKLIGHT_LINUX_BACKEND=OFF
    -DUPDATE_TRANSLATIONS=OFF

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
    url: https://github.com/lxqt/liblxqt.git
    ref: fc76460b6f619dc8b05fbfd94cedb37493cfbc8b
