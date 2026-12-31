kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst

variables:
  cmake-local: >-
    -DCMAKE_INSTALL_PREFIX=/usr
    -DCMAKE_INSTALL_LIBDIR=lib/x86_64-linux-gnu
    -DLIBUV_BUILD_SHARED=ON
    -DLIBUV_BUILD_TESTS=OFF
    -DENABLE_CLANG_TIDY=OFF

public:
  bst:
    split-rules:
      devel:
        - /usr/include/**
        - /usr/lib/pkgconfig/**
        - /usr/lib/*.a
        - /usr/lib/x86_64-linux-gnu/pkgconfig/**
        - /usr/lib/x86_64-linux-gnu/cmake/**
        - /usr/lib/x86_64-linux-gnu/*.a
        - /usr/lib/x86_64-linux-gnu/libuv.so
      runtime:
        - /**

sources:
  - kind: git_repo
    url: https://github.com/libuv/libuv.git
    ref: 840404ce8ba7cc0204be52389a6cfff9f2c90fb6
