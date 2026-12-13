# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2024-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="beetle-vb-lr"
PKG_VERSION="d5ae54c8e23b573a3b34e888b2d48a588027e92c"
PKG_SHA256="ccbed557d3f316c9123f81d1ca5357c5f12100bad6aea3326caefca2a1c08189"
PKG_LICENSE="GPL-2.0-or-later"
PKG_SITE="https://github.com/libretro/beetle-vb-libretro"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain retroarch core-info"
PKG_LONGDESC="libretro implementation of Mednafen VB. (VirtualBoy)"

makeinstall_target() {
  cp "$(get_build_dir core-info)"/mednafen_vb_libretro.info "${PKG_BUILD}"/
  ${STRIP} "${PKG_BUILD}"/mednafen_vb_libretro.so
}
