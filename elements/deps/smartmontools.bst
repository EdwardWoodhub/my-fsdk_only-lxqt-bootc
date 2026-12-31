kind: autotools

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-autotools.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/systemd-libs.bst

variables:
  sbindir: "%{bindir}"
  command-subdir: smartmontools
  autogen: AUTOMAKE=automake ACLOCAL=aclocal ./autogen.sh
  conf-local: >-
    --with-systemdsystemunitdir=/usr/lib/systemd/system

sources:
  - kind: git_repo
    url: https://github.com/smartmontools/smartmontools.git
    ref: f276b249fdc84019403491303479485030ac7c80
