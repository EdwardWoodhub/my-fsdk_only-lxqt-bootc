kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst

variables:
  cmake-local: >-
    -DCMAKE_INSTALL_PREFIX=/usr
    -DENABLE_SYSTEM_YYJSON=OFF
    -DBUILD_FLASHFETCH=OFF
    -DBUILD_TESTS=OFF

sources:
  - kind: git_repo
    url: https://github.com/fastfetch-cli/fastfetch.git
    ref: 870cc8e7d337495037994b16e1e39f109ca1bd30
