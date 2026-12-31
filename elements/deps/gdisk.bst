kind: make

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-make.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/util-linux.bst
  - junctions/freedesktop-sdk.bst:components/popt.bst

config:
  build-commands:
    (<):
      - sed -i 's|<ncursesw/ncurses.h>|<ncurses.h>|' gptcurses.cc
      - sed -i 's|^CGDISK_LDLIBS=-lncursesw|CGDISK_LDLIBS=-lncursesw -ltinfow|' Makefile
      - grep -q '^CGDISK_LDLIBS=-lncursesw -ltinfow' Makefile
  install-commands:
    - install -Dm755 gdisk "%{install-root}%{bindir}/gdisk"
    - install -Dm755 cgdisk "%{install-root}%{bindir}/cgdisk"
    - install -Dm755 sgdisk "%{install-root}%{bindir}/sgdisk"
    - install -Dm755 fixparts "%{install-root}%{bindir}/fixparts"

sources:
  - kind: git_repo
    url: https://git.code.sf.net/p/gptfdisk/code
    track: master
    ref: e32052d3d62852008691d04aece64f4ac830a579
