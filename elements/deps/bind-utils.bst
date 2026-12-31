kind: autotools

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-autotools.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - deps/libuv.bst
  - junctions/freedesktop-sdk.bst:components/openssl.bst
  - junctions/freedesktop-sdk.bst:components/liburcu.bst
  - junctions/freedesktop-sdk.bst:components/libcap.bst
  - junctions/freedesktop-sdk.bst:components/libnghttp2.bst
  - junctions/freedesktop-sdk.bst:components/libidn2.bst

variables:
  sbindir: "%{bindir}"
  autogen: autoreconf -fi
  conf-local: >-
    --libdir=/usr/lib/x86_64-linux-gnu
    --disable-geoip
    --enable-doh
    --with-libnghttp2=yes
    --with-libidn2=yes
    --without-libxml2
    --without-json-c
    --without-readline
    --without-cmocka
    --without-jemalloc

public:
  bst:
    split-rules:
      devel:
        - /usr/include/**
        - /usr/lib/pkgconfig/**
        - /usr/lib/*.a
        - /usr/lib/x86_64-linux-gnu/pkgconfig/**
        - /usr/lib/x86_64-linux-gnu/*.a
      runtime:
        - /**

sources:
  - kind: git_repo
    url: https://gitlab.isc.org/isc-projects/bind9.git
    ref: 1d7ea6e3cb45be4dddf07d868e39b3ee975dfb7a
