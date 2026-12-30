kind: autotools

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-make.bst
  - junctions/freedesktop-sdk.bst:components/autoconf.bst
  - junctions/freedesktop-sdk.bst:components/autoconf-archive.bst
  - junctions/freedesktop-sdk.bst:components/automake.bst
  - junctions/freedesktop-sdk.bst:components/libtool.bst
  - junctions/freedesktop-sdk.bst:components/gettext.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - deps/rpcsvc-proto.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/glib.bst
  - junctions/freedesktop-sdk.bst:components/libxml2.bst
  - junctions/freedesktop-sdk.bst:components/openssl.bst
  - junctions/freedesktop-sdk.bst:components/libtirpc.bst
  - junctions/freedesktop-sdk.bst:components/fuse3.bst
  - junctions/freedesktop-sdk.bst:components/linux-pam.bst
  - junctions/freedesktop-sdk.bst:components/systemd-libs.bst
  - junctions/freedesktop-sdk.bst:components/icu.bst
  - junctions/freedesktop-sdk.bst:components/procps.bst

variables:
  command-subdir: open-vm-tools
  autogen: autoreconf -fi
  conf-local: >-
    --without-kernel-modules --without-root-privileges --without-x
    --without-gtk3 --without-gtk4 --without-gtkmm3 --without-gtkmm4
    --without-dnet --without-xmlsec1 --disable-deploypkg --disable-vgauth
    --disable-docs --disable-tests --disable-multimon --disable-resolutionkms
    --disable-libappmonitor --disable-servicediscovery --disable-salt-minion
    --disable-containerinfo --with-fuse=fuse3 --with-tirpc --with-pam
    --with-ssl --with-xml2 --with-icu --with-udev-rules-dir=/usr/lib/udev/rules.d

public:
  bst:
    split-rules:
      devel:
        - /usr/include/**
        - /usr/lib/pkgconfig/**
        - /usr/lib/*.a
        - /usr/lib/x86_64-linux-gnu/pkgconfig/**
        - /usr/lib/x86_64-linux-gnu/*.a
      runtime:
        - /**

sources:
  - kind: git_repo
    url: https://github.com/vmware/open-vm-tools.git
    track: "stable-13.1.10"
    ref: f2ab6bc022918fd952b5de86c3aa9dfd6c0efa19
