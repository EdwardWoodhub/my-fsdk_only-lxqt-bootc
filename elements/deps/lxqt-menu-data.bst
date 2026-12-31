kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - deps/lxqt2-build-tools.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - junctions/freedesktop-sdk.bst:components/grep.bst
  - deps/qtbase.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - deps/qttools.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release

public:
  bst:
    split-rules:
      runtime:
        - '/**'

sources:
  - kind: git_repo
    url: https://github.com/lxqt/lxqt-menu-data.git
    ref: 3f484ccb5696d3a8dd4cd73a8091e3d3ba267a16
