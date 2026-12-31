kind: make

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-make.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst

config:
  install-commands:
    - install -Dm755 tree "%{install-root}%{bindir}/tree"
    - |
      if [ -f doc/tree.1 ]; then
        install -Dm644 doc/tree.1 "%{install-root}%{datadir}/man/man1/tree.1"
      fi

sources:
  - kind: git_repo
    url: https://gitlab.com/OldManProgrammer/unix-tree.git
    ref: 1a41b51bea1cec4109eb9f726370449b384b4576
