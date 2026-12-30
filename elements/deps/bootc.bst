kind: make

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-make.bst
  - junctions/freedesktop-sdk.bst:components/rust.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/ostree.bst
  - junctions/freedesktop-sdk.bst:components/glib.bst
  - junctions/freedesktop-sdk.bst:components/openssl.bst
  - junctions/freedesktop-sdk.bst:components/zstd.bst
  - junctions/freedesktop-sdk.bst:components/sqlite.bst
  - junctions/freedesktop-sdk.bst:components/libcap.bst
  - junctions/freedesktop-sdk.bst:components/systemd-libs.bst

config:
  build-commands:
    - |
      make bin SHELL=/bin/bash DISABLE_DOCS=1 \
        CARGO_OPTIONS='--no-default-features --features "install-to-disk pre-6.15"'
  install-commands:
    - |
      make install install-ostree-hooks SHELL=/bin/bash \
        DESTDIR="%{install-root}" prefix=/usr DISABLE_DOCS=1 SKIP_BUILD=1

public:
  bst:
    split-rules:
      runtime:
        - /**

sources:
  - kind: git_repo
    url: https://github.com/bootc-dev/bootc.git
    track: "v1.17.6"
    ref: b3bf6d2d29a7cd3bd1f9617b469350cc18015630
  - kind: cargo2
    ref: []
