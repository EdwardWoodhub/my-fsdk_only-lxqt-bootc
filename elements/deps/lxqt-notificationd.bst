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

depends:
  - deps/qtbase.bst
  - deps/kwindowsystem.bst
  - deps/liblxqt.bst
  - deps/layer-shell-qt.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DUPDATE_TRANSLATIONS=OFF
    -DLXQT_NOTIFICATION_BUILD_TESTS=OFF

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
    url: https://github.com/lxqt/lxqt-notificationd.git
    ref: aaaae2a3e7ab86f67c1eb54e83322cf2d52a377b
