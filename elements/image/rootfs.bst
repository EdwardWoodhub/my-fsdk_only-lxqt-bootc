kind: compose

build-depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
  - junctions/freedesktop-sdk.bst:components/linux.bst
  - junctions/freedesktop-sdk.bst:components/systemd.bst
  - junctions/freedesktop-sdk.bst:components/dbus.bst
  - junctions/freedesktop-sdk.bst:components/networkmanager.bst
  - junctions/freedesktop-sdk.bst:components/pipewire.bst
  - junctions/freedesktop-sdk.bst:components/flatpak.bst
  - junctions/freedesktop-sdk.bst:components/xwayland.bst
  # Mesa 运行时扩展（安装前缀 /usr/lib/x86_64-linux-gnu/GL/default）
  - junctions/freedesktop-sdk.bst:extensions/mesa/mesa.bst
  # 核心系统 / OSTree / initramfs / 容器运行时栈
  - junctions/freedesktop-sdk.bst:components/ostree.bst
  - junctions/freedesktop-sdk.bst:components/composefs.bst
  - junctions/freedesktop-sdk.bst:components/podman.bst
  - junctions/freedesktop-sdk.bst:components/crun.bst
  - junctions/freedesktop-sdk.bst:components/conmon.bst
  - junctions/freedesktop-sdk.bst:components/skopeo.bst
  - junctions/freedesktop-sdk.bst:components/netavark.bst
  - junctions/freedesktop-sdk.bst:components/aardvark-dns.bst
  - junctions/freedesktop-sdk.bst:components/dracut.bst
  - junctions/freedesktop-sdk.bst:components/kmod.bst
  - junctions/freedesktop-sdk.bst:components/ca-certificates.bst
  - junctions/freedesktop-sdk.bst:components/openssh.bst
  - junctions/freedesktop-sdk.bst:components/libfido2.bst
  - deps/openssh-sshd.bst
  # 字体、图标与桌面数据库工具
  - junctions/freedesktop-sdk.bst:components/desktop-file-utils.bst
  - junctions/freedesktop-sdk.bst:components/fontconfig.bst
  - junctions/freedesktop-sdk.bst:components/shared-mime-info.bst
  - junctions/freedesktop-sdk.bst:components/hicolor-icon-theme.bst
  - junctions/freedesktop-sdk.bst:components/dejavu-fonts.bst
  - junctions/freedesktop-sdk.bst:components/liberation-fonts.bst
  # 基础 CLI 与磁盘/网络工具
  - junctions/freedesktop-sdk.bst:components/iproute2.bst
  - junctions/freedesktop-sdk.bst:components/iputils.bst
  - junctions/freedesktop-sdk.bst:components/procps.bst
  - junctions/freedesktop-sdk.bst:components/which.bst
  - junctions/freedesktop-sdk.bst:components/less.bst
  - junctions/freedesktop-sdk.bst:components/strace.bst
  - junctions/freedesktop-sdk.bst:components/sed.bst
  - junctions/freedesktop-sdk.bst:components/gawk.bst
  - junctions/freedesktop-sdk.bst:components/diffutils.bst
  - junctions/freedesktop-sdk.bst:components/findutils.bst
  - junctions/freedesktop-sdk.bst:components/grep.bst
  - junctions/freedesktop-sdk.bst:components/tar.bst
  - junctions/freedesktop-sdk.bst:components/cpio.bst
  - junctions/freedesktop-sdk.bst:components/gzip.bst
  - junctions/freedesktop-sdk.bst:components/xz.bst
  - junctions/freedesktop-sdk.bst:components/zstd.bst
  - junctions/freedesktop-sdk.bst:components/unzip.bst
  - junctions/freedesktop-sdk.bst:components/file.bst
  - junctions/freedesktop-sdk.bst:components/nano.bst
  - junctions/freedesktop-sdk.bst:components/jq.bst
  - junctions/freedesktop-sdk.bst:components/rsync.bst
  - junctions/freedesktop-sdk.bst:components/curl.bst
  - junctions/freedesktop-sdk.bst:components/wget2.bst
  - junctions/freedesktop-sdk.bst:components/e2fsprogs.bst
  - junctions/freedesktop-sdk.bst:components/dosfstools.bst
  - junctions/freedesktop-sdk.bst:components/parted.bst
  - junctions/freedesktop-sdk.bst:components/pciutils.bst
  - junctions/freedesktop-sdk.bst:components/usbutils.bst
  - junctions/freedesktop-sdk.bst:components/git.bst
  - junctions/freedesktop-sdk.bst:components/patch.bst
  # 合成器与系统配置
  - deps/wlroots.bst
  - deps/seatd.bst
  - deps/labwc.bst
  # Batch 2: 原生 bootc / bootupd / open-vm-tools
  - deps/bootc.bst
  - deps/bootupd.bst
  - deps/open-vm-tools.bst
    # Batch 3a: 原生 CLI 与 Wayland 工具
  - deps/wlr-randr.bst
  - deps/tree.bst
  - deps/tmux.bst
  - deps/htop.bst
  - deps/psmisc.bst
  - deps/lsof.bst
  - deps/smartmontools.bst
  - deps/gdisk.bst
  - deps/fastfetch.bst
  - deps/bind-utils.bst
  - deps/micro.bst
  # Batch 3b: 原生字体与图标主题
  - deps/google-noto-sans-cjk-sc-fonts.bst
  - deps/papirus-icon-theme.bst
  - deps/adwaita-icon-theme.bst
  # Batch 3c-1: 原生 Qt6 6.12.1 精简核心（qttools 仅入 devel/缓存）
  - deps/qtbase.bst
  - deps/qtsvg.bst
  - deps/qttools.bst
  # Batch 3c-2: 原生 KF6 / LayerShellQt / LXQt 地基库与 lxqt-themes
  - deps/plasma-wayland-protocols.bst
  - deps/lxqt2-build-tools.bst
  - deps/lxqt-menu-data.bst
  - deps/lxqt-themes.bst
  - deps/kwindowsystem.bst
  - deps/layer-shell-qt.bst
  - deps/libqtxdg.bst
  - deps/qtxdg-tools.bst
  - deps/libdbusmenu-lxqt.bst
  - deps/liblxqt.bst
  - deps/lxqt-globalkeys.bst
  - deps/libfm-qt.bst
  - deps/qtermwidget.bst
  # Batch 3d: 原生 LXQt 桌面应用（清零 fedora-packages.txt 运行时包）
  - deps/lxqt-panel.bst
  - deps/pcmanfm-qt.bst
  - deps/lxqt-notificationd.bst
  - deps/qterminal.bst
  - deps/lxqt-qtplugin.bst
  - deps/lxqt-session.bst
  - deps/lximage-qt.bst
  - system/rootfs-config.bst
  - system/bootc-kernel-layout.bst

config:
  include:
    - runtime
    - orphans
  exclude:
    - devel
    - debug
  include-orphans: True
