kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/extra-cmake-modules.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xorgproto.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xcb.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - junctions/freedesktop-sdk.bst:components/grep.bst
  - deps/lxqt2-build-tools.bst
  - deps/qttools.bst

depends:
  - deps/qtbase.bst
  - deps/lxqt-menu-data.bst
  - junctions/freedesktop-sdk.bst:components/glib.bst
  - junctions/freedesktop-sdk.bst:components/libexif.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xcb.bst
  - junctions/freedesktop-sdk.bst:components/xcb-util.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-x11.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DBUILD_DOCUMENTATION=OFF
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
    url: https://github.com/lxqt/libfm-qt.git
    ref: c992d6d6abc4b7b7682c746752940b9450665cf9
