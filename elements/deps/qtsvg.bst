kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst

depends:
  - deps/qtbase.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DQT_BUILD_TESTS=OFF
    -DQT_BUILD_EXAMPLES=OFF

config:
  install-commands:
    (>):
      - |
        for f in libQt6Svg.so.6 libQt6SvgWidgets.so.6; do
          if [ ! -e "%{install-root}/usr/lib/$f" ]; then
            echo "=== qtsvg missing /usr/lib/$f ==="
            find "%{install-root}" -name 'libQt6Svg*' | head -n 30
            exit 1
          fi
        done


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
    url: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtsvg-everywhere-src-6.12.1.tar.xz
    ref: 6a7157a9a0556a129ae6582c7fbe57a0d6c0b83083cfcbd38d5d4a93b30c46e1
    base-dir: '*'
