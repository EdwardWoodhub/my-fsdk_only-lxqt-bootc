kind: manual

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst

config:
  install-commands:
    - install -d "%{install-root}%{datadir}/icons"
    - cp -a -- Papirus Papirus-Dark Papirus-Light "%{install-root}%{datadir}/icons/"
    - |
      if [ -f LICENSE ]; then
        install -Dm644 LICENSE "%{install-root}%{datadir}/licenses/papirus-icon-theme/LICENSE"
      fi

sources:
  - kind: tar
    url: https://github.com/PapirusDevelopmentTeam/papirus-icon-theme/archive/5f8b701d7521e27b4859d7e4f9b0da4c423c036c.tar.gz
    ref: d57b247be05c92cb7473680138e84741665be7abeca0fcad983ac58494195ea7
    base-dir: '*'
