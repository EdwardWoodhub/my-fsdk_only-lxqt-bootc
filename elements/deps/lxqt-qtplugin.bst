kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - junctions/freedesktop-sdk.bst:components/perl.bst
  - junctions/freedesktop-sdk.bst:components/grep.bst
  - deps/lxqt2-build-tools.bst
  - deps/qttools.bst

depends:
  - deps/qtbase.bst
  - deps/qtsvg.bst
  - deps/libqtxdg.bst
  - deps/libdbusmenu-lxqt.bst
  - deps/libfm-qt.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release

config:
  install-commands:
    (>):
      - |
        test -e "%{install-root}/usr/plugins/platformthemes/libqtlxqt.so" || {
          echo "=== missing libqtlxqt.so under /usr/plugins/platformthemes ==="
          find "%{install-root}" -name '*qtlxqt*' | head -n 20
          exit 1
        }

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
    url: https://github.com/lxqt/lxqt-qtplugin.git
    ref: 37b54c19f04257292605bfe1b95a189232bd7163
