kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - deps/qtbase.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DLXQT_ETC_XDG_DIR=/etc/xdg

public:
  bst:
    split-rules:
      devel:
        - '/**'

sources:
  - kind: git_repo
    url: https://github.com/lxqt/lxqt-build-tools.git
    ref: ca90f9b0c5eedc3ab89d4031811dff833392bf3b
