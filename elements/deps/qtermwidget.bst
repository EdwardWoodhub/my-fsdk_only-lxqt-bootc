kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - deps/lxqt2-build-tools.bst
  - deps/qttools.bst

depends:
  - deps/qtbase.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DBUILD_EXAMPLE=OFF
    -DQTERMWIDGET_USE_UTEMPTER=OFF
    -DQTERMWIDGET_BUILD_PYTHON_BINDING=OFF
    -DUSE_UTF8PROC=OFF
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
    url: https://github.com/lxqt/qtermwidget.git
    ref: 9b88d2659dbaeb297ff9a90debb76e5a5016209b
