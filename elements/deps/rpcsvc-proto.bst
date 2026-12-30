kind: autotools

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-make.bst
  - junctions/freedesktop-sdk.bst:components/autoconf.bst
  - junctions/freedesktop-sdk.bst:components/automake.bst
  - junctions/freedesktop-sdk.bst:components/libtool.bst
  - junctions/freedesktop-sdk.bst:components/gettext.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst

variables:
  autogen: autoreconf -fi

public:
  bst:
    split-rules:
      devel:
        - /usr/include/**
      runtime:
        - /**

sources:
  - kind: git_repo
    url: https://github.com/thkukuk/rpcsvc-proto.git
    track: "v1.4.4"
    ref: c65926005e50da02a4da3e26abc42eded36cd19d
