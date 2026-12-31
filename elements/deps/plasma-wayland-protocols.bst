kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/extra-cmake-modules.bst
  - junctions/freedesktop-sdk.bst:components/wayland.bst
  - deps/qtbase.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DBUILD_TESTING=OFF

public:
  bst:
    split-rules:
      devel:
        - '/**'

sources:
  - kind: git_repo
    url: https://github.com/KDE/plasma-wayland-protocols.git
    ref: c5ac4db818f4a575a6ccfe0065b73ecfaba6e93e
