kind: meson

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-meson.bst
  - junctions/freedesktop-sdk.bst:components/wayland-protocols.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/wayland.bst

sources:
  - kind: git_repo
    url: https://git.sr.ht/~emersion/wlr-randr
    ref: 11f876d0a6543a3923be9967931b89395b20116b
