kind: manual

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/unzip.bst

config:
  build-commands:
    - unzip -o 08_NotoSansCJKsc.zip -d extracted
  install-commands:
    - install -d "%{install-root}%{datadir}/fonts/noto-cjk"
    - install -m644 extracted/NotoSansCJKsc-*.otf "%{install-root}%{datadir}/fonts/noto-cjk/"
    - test "$(ls -1 "%{install-root}%{datadir}/fonts/noto-cjk/"*.otf | wc -l)" -eq 7
    - install -Dm644 extracted/LICENSE "%{install-root}%{datadir}/licenses/google-noto-sans-cjk-sc-fonts/LICENSE"

sources:
  - kind: remote
    url: https://github.com/notofonts/noto-cjk/releases/download/Sans2.004/08_NotoSansCJKsc.zip
    ref: a927e56f53bd6c3b920bc139c0b94aa36c7d9ad0cf009b159437a1a003581140
    filename: 08_NotoSansCJKsc.zip
