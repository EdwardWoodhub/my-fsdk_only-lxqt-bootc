kind: make

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-make.bst
  - junctions/freedesktop-sdk.bst:components/rust.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/openssl.bst

config:
  build-commands:
    - |
      make all RELEASE=1
  install-commands:
    - |
      make install install-systemd-unit DESTDIR="%{install-root}" PREFIX=/usr RELEASE=1
      ln -sfn bootupctl "%{install-root}/usr/bin/bootupd"

public:
  bst:
    split-rules:
      runtime:
        - /**

sources:
  - kind: git_repo
    url: https://github.com/coreos/bootupd.git
    track: "v0.3.2"
    ref: 74828e964db0ad7414c570750f122299962c8d9e
  - kind: cargo2
    ref: []
