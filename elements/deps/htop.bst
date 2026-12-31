kind: autotools

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-autotools.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/libnl.bst
  - junctions/freedesktop-sdk.bst:components/libcap.bst

variables:
  autogen: ./autogen.sh
  conf-local: >-
    --enable-unicode

sources:
  - kind: git_repo
    url: https://github.com/htop-dev/htop.git
    ref: 20882b8ef8271fb49ea0eb74bbfd484e9b0a11d8
