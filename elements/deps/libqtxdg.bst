kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - deps/lxqt2-build-tools.bst

depends:
  - deps/qtbase.bst
  - deps/qtsvg.bst
  - junctions/freedesktop-sdk.bst:components/glib.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DBUILD_TESTS=OFF
    -DBUILD_DEV_UTILS=OFF
    -DQTXDG_INSTALL_DEFAPPS_CONFIG=ON

config:
  install-commands:
    (>):
      - |
        P=$(find "%{install-root}/usr/plugins/iconengines" -name '*XdgIcon*.so' 2>/dev/null | head -n 1)
        if [ -z "$P" ]; then
          echo "=== missing Qt6XdgIconPlugin under /usr/plugins/iconengines ==="
          find "%{install-root}" -name '*XdgIcon*' | head -n 20
          exit 1
        fi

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
    url: https://github.com/lxqt/libqtxdg.git
    ref: cc7f9b4e29889e2bcda160ff843c14f0bd799e94
