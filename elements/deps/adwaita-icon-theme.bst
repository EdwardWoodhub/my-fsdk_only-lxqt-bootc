kind: manual

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst

config:
  install-commands:
    - |
      DEST="%{install-root}%{datadir}/icons/Adwaita"
      LIC="%{install-root}%{datadir}/licenses/adwaita-icon-theme"
      install -d "$DEST" "$LIC" "%{install-root}%{datadir}/pkgconfig"
      install -m644 COPYING COPYING_CCBYSA3 COPYING_LGPL "$LIC/"
      install -m644 index.theme "$DEST/index.theme"
      cp -a -- Adwaita/. "$DEST/"

      # 对齐 tools/find_cursors_win32.py：剔除非软链的 *.cur / *.ani
      for f in "$DEST/cursors/"*.cur "$DEST/cursors/"*.ani; do
        if [ -f "$f" ] && [ ! -L "$f" ]; then
          rm -f "$f"
        fi
      done

      install -d "$DEST/scalable/status"
      ln -sfn ../places/folder.svg "$DEST/scalable/status/folder-open.svg"

      link_cursors() {
        src="$1"
        shift
        test -e "$DEST/cursors/$src"
        for dest in "$@"; do
          ln -sfn "$src" "$DEST/cursors/$dest"
        done
      }

      link_cursors all-resize fleur
      link_cursors crosshair cross cross_reverse diamond_cross tcross
      link_cursors context-menu dnd-ask
      link_cursors default arrow dnd-move left_ptr top_left_arrow move
      link_cursors e-resize right_side
      link_cursors ew-resize sb_h_double_arrow
      link_cursors grab hand1
      link_cursors help question_arrow
      link_cursors n-resize top_side
      link_cursors ne-resize top_right_corner
      link_cursors nesw-resize fd_double_arrow
      link_cursors ns-resize sb_v_double_arrow
      link_cursors nw-resize top_left_corner
      link_cursors nwse-resize bd_double_arrow
      link_cursors pointer hand2
      link_cursors s-resize bottom_side
      link_cursors se-resize bottom_right_corner
      link_cursors sw-resize bottom_left_corner
      link_cursors text xterm
      link_cursors w-resize left_side
      link_cursors wait watch

      cat <<'EOF' > "%{install-root}%{datadir}/pkgconfig/adwaita-icon-theme.pc"
      Name: adwaita-icon-theme
      Description: A collection of icons used as the basis for GNOME themes
      Version: 51.0
      EOF

sources:
  - kind: tar
    url: https://github.com/GNOME/adwaita-icon-theme/archive/70ecd52fbe844304ed4f845a04a1757fa6284884.tar.gz
    ref: c03e649ca9e9184c9a6dadf3a6763864d341dc0513cf04c7dfc512a0f726ab04
    base-dir: '*'
