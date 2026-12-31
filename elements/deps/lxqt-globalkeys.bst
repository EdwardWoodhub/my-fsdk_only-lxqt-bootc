kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xorgproto.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - junctions/freedesktop-sdk.bst:components/grep.bst
  - deps/lxqt2-build-tools.bst
  - deps/qttools.bst

depends:
  - deps/qtbase.bst
  - deps/liblxqt.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-x11.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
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
    url: https://github.com/lxqt/lxqt-globalkeys.git
    ref: 255f1626e500c73475d98bb1fc9f3fd5eaedfc46
