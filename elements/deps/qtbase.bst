kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/wayland-protocols.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xorgproto.bst
  - junctions/freedesktop-sdk.bst:components/xorg-proto-xcb.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - junctions/freedesktop-sdk.bst:components/python3.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/glib.bst
  - junctions/freedesktop-sdk.bst:components/dbus.bst
  - junctions/freedesktop-sdk.bst:components/icu.bst
  - junctions/freedesktop-sdk.bst:components/openssl.bst
  - junctions/freedesktop-sdk.bst:components/sqlite.bst
  - junctions/freedesktop-sdk.bst:components/zlib.bst
  - junctions/freedesktop-sdk.bst:components/zstd.bst
  - junctions/freedesktop-sdk.bst:components/fontconfig.bst
  - junctions/freedesktop-sdk.bst:components/freetype.bst
  - junctions/freedesktop-sdk.bst:components/harfbuzz.bst
  - junctions/freedesktop-sdk.bst:components/libpng.bst
  - junctions/freedesktop-sdk.bst:components/jpeg.bst
  - junctions/freedesktop-sdk.bst:components/libdrm.bst
  - junctions/freedesktop-sdk.bst:components/libinput.bst
  - junctions/freedesktop-sdk.bst:components/mtdev.bst
  - junctions/freedesktop-sdk.bst:components/systemd-libs.bst
  - junctions/freedesktop-sdk.bst:components/libglvnd.bst
  - junctions/freedesktop-sdk.bst:components/libxkbcommon.bst
  - junctions/freedesktop-sdk.bst:components/wayland.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-x11.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xext.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xfixes.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xrender.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xi.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xcursor.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xrandr.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xkbfile.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xshmfence.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-xcb.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-ice.bst
  - junctions/freedesktop-sdk.bst:components/xorg-lib-sm.bst
  - junctions/freedesktop-sdk.bst:components/xcb-util.bst
  - junctions/freedesktop-sdk.bst:components/xcb-util-cursor.bst
  - junctions/freedesktop-sdk.bst:components/xcb-util-image.bst
  - junctions/freedesktop-sdk.bst:components/xcb-util-keysyms.bst
  - junctions/freedesktop-sdk.bst:components/xcb-util-renderutil.bst
  - junctions/freedesktop-sdk.bst:components/xcb-util-wm.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DINSTALL_LIBDIR=lib
    -DINSTALL_LIBEXECDIR=libexec
    -DQT_BUILD_TESTS=OFF
    -DQT_BUILD_EXAMPLES=OFF
    -DQT_BUILD_BENCHMARKS=OFF
    -DFEATURE_system_doubleconversion=OFF
    -DFEATURE_system_pcre2=OFF
    -DFEATURE_system_libb2=OFF
    -DFEATURE_system_textmarkdownreader=OFF
    -DFEATURE_glib=ON
    -DFEATURE_icu=ON
    -DFEATURE_system_freetype=ON
    -DFEATURE_fontconfig=ON
    -DFEATURE_system_harfbuzz=ON
    -DFEATURE_system_jpeg=ON
    -DFEATURE_system_png=ON
    -DFEATURE_libinput=ON
    -DFEATURE_mtdev=ON
    -DFEATURE_evdev=ON
    -DFEATURE_tslib=OFF
    -DFEATURE_opengl=ON
    -DFEATURE_egl=ON
    -DFEATURE_vulkan=OFF
    -DFEATURE_eglfs=OFF
    -DFEATURE_xcb=ON
    -DFEATURE_xcb_sm=ON
    -DFEATURE_wayland=ON
    -DFEATURE_wayland_client=ON
    -DFEATURE_wayland_server=OFF
    -DFEATURE_wayland_egl=ON
    -DFEATURE_libproxy=OFF
    -DFEATURE_gssapi=OFF
    -DFEATURE_cups=OFF

public:
  bst:
    split-rules:
      devel:
        - /usr/include/**
        - /usr/lib/**/cmake/**
        - /usr/lib/pkgconfig/**
        - /usr/lib/**/metatypes/**
        - /usr/lib/**/mkspecs/**
        - /usr/lib/*.a
        - /usr/lib/*.prl
        - /usr/share/qt6/mkspecs/**
        - /usr/libexec/moc
        - /usr/libexec/rcc
        - /usr/libexec/uic
        - /usr/libexec/qlalr
        - /usr/libexec/qvkgen
        - /usr/libexec/syncqt
        - /usr/libexec/cmake_automoc_parser
        - /usr/libexec/qtwaylandscanner
      runtime:
        - /**

sources:
  - kind: tar
    url: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtbase-everywhere-src-6.12.1.tar.xz
    ref: cd837bb9fd631e20439a04eaa0c2f252f19ad92fdf5adf10229d0fbc2fab2d53
    base-dir: '*'
