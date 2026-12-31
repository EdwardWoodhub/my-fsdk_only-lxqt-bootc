kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/extra-cmake-modules.bst
  - junctions/freedesktop-sdk.bst:components/wayland-protocols.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xorgproto.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xcb.bst
  - deps/plasma-wayland-protocols.bst
  - deps/qttools.bst

depends:
  - deps/qtbase.bst
  - junctions/freedesktop-sdk.bst:components/wayland.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-x11.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xcb.bst
  - junctions/freedesktop-sdk.bst:components/xcb-util-keysyms.bst
  - junctions/freedesktop-sdk.bst:components/xcb-util-wm.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DBUILD_TESTING=OFF
    -DKWINDOWSYSTEM_QML=OFF
    -DKWINDOWSYSTEM_X11=ON
    -DKWINDOWSYSTEM_WAYLAND=ON
    -DKDE_INSTALL_QTPLUGINDIR=plugins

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
    url: https://github.com/KDE/kwindowsystem.git
    ref: 09bbe2936791b436ddd4615640da47ac8a87f71e
