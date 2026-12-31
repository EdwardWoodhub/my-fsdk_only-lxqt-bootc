kind: autotools

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-autotools.bst
  - junctions/freedesktop-sdk.bst:components/groff.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/libtirpc.bst

variables:
  autogen: autoreconf -fi

sources:
  - kind: git_repo
    url: https://github.com/lsof-org/lsof.git
    ref: 646395f8e893edb5572405b2311a079f55f269f2
