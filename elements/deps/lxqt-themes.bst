kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - deps/lxqt2-build-tools.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - junctions/freedesktop-sdk.bst:components/grep.bst
  - deps/qtbase.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst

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
    url: https://github.com/lxqt/lxqt-themes.git
    ref: cd5e10c57cad578f1f9329a1a0370d0987d9845d
