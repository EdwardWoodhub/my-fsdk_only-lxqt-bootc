kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - junctions/freedesktop-sdk.bst:components/grep.bst
  - deps/lxqt2-build-tools.bst
  - deps/qttools.bst
  - junctions/freedesktop-sdk.bst:components/perl-yaml-tiny.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xorgproto.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xcb.bst
  - junctions/freedesktop-sdk.bst:components/extra-cmake-modules.bst
  - junctions/freedesktop-sdk.bst:components/wayland-protocols.bst

depends:
  - deps/qtbase.bst
  - deps/kwindowsystem.bst
  - deps/liblxqt.bst
  - deps/lxqt-globalkeys.bst
  - deps/lxqt-menu-data.bst
  - deps/layer-shell-qt.bst
  - deps/libdbusmenu-lxqt.bst
  - junctions/freedesktop-sdk.bst:components/wayland.bst
  - junctions/freedesktop-sdk.bst:components/libxkbcommon.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-x11.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xcb.bst
  - junctions/freedesktop-sdk.bst:components/xcb-util.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xfixes.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xdamage.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xcomposite.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xtst.bst
  - junctions/freedesktop-sdk.bst:components/libpulse.bst
  - junctions/freedesktop-sdk.bst:components/alsa-lib.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DUPDATE_TRANSLATIONS=OFF
    -DWITH_SCREENSAVER_FALLBACK=ON
    -DMOUNT_PLUGIN=No
    -DSYSSTAT_PLUGIN=No
    -DSENSORS_PLUGIN=No
    -DCPULOAD_PLUGIN=No
    -DNETWORKMONITOR_PLUGIN=No
    -DVOLUME_PLUGIN=Yes
    -DVOLUME_USE_PULSEAUDIO=Yes
    -DVOLUME_USE_ALSA=Yes

public:
  bst:
    split-rules:
      devel:
        - /usr/include/**
        - /usr/lib/**/cmake/**
        - /usr/share/cmake/**
        - /usr/lib/pkgconfig/**
        - /usr/share/pkgconfig/**
        - /usr/lib/*.a
      runtime:
        - /**

sources:
  - kind: git_repo
    url: https://github.com/lxqt/lxqt-panel.git
    ref: d9b879dbd30a8617becee2dfd5e2fdee8d5b2b36
