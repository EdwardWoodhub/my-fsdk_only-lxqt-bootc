kind: autotools

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-autotools.bst
  - junctions/freedesktop-sdk.bst:components/bison.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/libevent.bst

variables:
  autogen: ./autogen.sh

sources:
  - kind: git_repo
    url: https://github.com/tmux/tmux.git
    ref: b6643ae547bb042f925024e75b4e5d1ad7597419
