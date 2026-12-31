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
  - deps/qtsvg.bst
  - deps/libfm-qt.bst
  - junctions/freedesktop-sdk.bst:components/libexif.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-x11.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xfixes.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release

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
    url: https://github.com/lxqt/lximage-qt.git
    ref: afca370c08c7e207b8a0e327e4ab4d290590df01
