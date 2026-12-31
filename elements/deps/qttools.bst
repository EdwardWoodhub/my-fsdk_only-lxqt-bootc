kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst

depends:
  - deps/qtbase.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DQT_BUILD_TESTS=OFF
    -DQT_BUILD_EXAMPLES=OFF
    -DFEATURE_linguist=ON
    -DFEATURE_assistant=OFF
    -DFEATURE_designer=OFF
    -DFEATURE_pixeltool=OFF
    -DFEATURE_distancefieldgenerator=OFF
    -DFEATURE_kmap2qmap=OFF
    -DFEATURE_objcnamemangler=OFF
    -DFEATURE_qtattributionsscanner=OFF
    -DFEATURE_qtplugininfo=OFF
    -DFEATURE_qdbus=OFF
    -DFEATURE_qtdiag=OFF
    -DFEATURE_qev=OFF
    -DFEATURE_qdoc=OFF

config:
  install-commands:
    (>):
      - |
        if [ ! -e "%{install-root}/usr/lib/cmake/Qt6LinguistTools/Qt6LinguistToolsConfig.cmake" ]; then
          echo "=== missing Qt6LinguistToolsConfig.cmake ==="
          find "%{install-root}" -name '*Linguist*' -o -name 'lrelease*' | head -n 20
          exit 1
        fi
        LREL="$(find "%{install-root}" \( -name 'lrelease' -o -name 'lrelease6' \) | head -n 1)"
        if [ -z "$LREL" ]; then
          echo "=== missing lrelease ==="
          find "%{install-root}" -name '*Linguist*' -o -name 'lrelease*' | head -n 20
          exit 1
        fi
        echo "Found lrelease: $LREL"


# 仅构建期工具（Qt6LinguistTools），整包归入 devel 域以便缓存同时排除出 layer0
public:
  bst:
    split-rules:
      devel:
        - '/**'

sources:
  - kind: tar
    url: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qttools-everywhere-src-6.12.1.tar.xz
    ref: 0d3d1a7eba32d1477f36211fb527c2c75f60cb10f3ddc41fdb804fd94147b640
    base-dir: '*'
