kind: cmake

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
  - junctions/freedesktop-sdk.bst:components/extra-cmake-modules.bst
  - junctions/freedesktop-sdk.bst:components/wayland-protocols.bst
  - junctions/freedesktop-sdk.bst:components/mesa-headers.bst
  - junctions/freedesktop-sdk.bst:components/pkg-config.bst
  - junctions/freedesktop-sdk.bst:components/python3.bst

depends:
  - deps/qtbase.bst
  - junctions/freedesktop-sdk.bst:components/wayland.bst
  - junctions/freedesktop-sdk.bst:components/libxkbcommon.bst

variables:
  cmake-local: >-
    -DCMAKE_BUILD_TYPE=Release
    -DKDE_INSTALL_QTPLUGINDIR=plugins

config:
  configure-commands:
    (<):
      - |
        python3 - <<'PYEOF'
        from pathlib import Path

        top = Path("CMakeLists.txt")
        t = top.read_text(encoding="utf-8")
        for old, new in [
            ("include(ECMQmlModule)\n", "# include(ECMQmlModule)\n"),
            ("find_package(Qt6 ${QT_MIN_VERSION} CONFIG REQUIRED COMPONENTS WaylandClient Qml)\n",
             "find_package(Qt6 ${QT_MIN_VERSION} CONFIG REQUIRED COMPONENTS WaylandClient)\n"),
            ("add_subdirectory(tests)\n", "# add_subdirectory(tests)\n"),
        ]:
            assert t.count(old) == 1, f"top CMakeLists mismatch for: {old!r} count={t.count(old)}"
            t = t.replace(old, new, 1)
        top.write_text(t, encoding="utf-8", newline="\n")

        src = Path("src/CMakeLists.txt")
        s = src.read_text(encoding="utf-8")
        old_s = "add_subdirectory(declarative)\n"
        assert s.count(old_s) == 1, f"src CMakeLists mismatch count={s.count(old_s)}"
        s = s.replace(old_s, "# add_subdirectory(declarative)\n", 1)
        src.write_text(s, encoding="utf-8", newline="\n")
        print("Patched layer-shell-qt CMakeLists: stripped Qml and tests")
        PYEOF
  install-commands:
    (>):
      - |
        P=$(find "%{install-root}/usr/plugins/wayland-shell-integration" -name 'liblayer-shell.so' 2>/dev/null | head -n 1)
        if [ -z "$P" ]; then
          echo "=== missing layer-shell plugin under /usr/plugins/wayland-shell-integration ==="
          find "%{install-root}" -name '*layer-shell*' | head -n 20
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
    url: https://github.com/KDE/layer-shell-qt.git
    ref: 034a61bc3d1dce51906803eeaa8752abff4c297c
