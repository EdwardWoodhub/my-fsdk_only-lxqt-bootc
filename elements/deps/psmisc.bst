kind: autotools

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-autotools.bst
  - junctions/freedesktop-sdk.bst:components/gettext.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst

variables:
  autogen: ./autogen.sh

sources:
  - kind: git_repo
    url: https://gitlab.com/psmisc/psmisc.git
    ref: 9091d6dbcce3d8fb87adf9249a2eb346d25a562c
