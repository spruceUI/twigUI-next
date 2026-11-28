# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="armnes-lr"
PKG_VERSION="12655bb17b115ec66fd08e10e02c6fbb53c85370"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/MagnominusGit/armNES"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="NES emulator for ARM and x86 handhelds"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/armnes_libretro.so
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/armnes_arcade_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/armnes_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/.${TARGET_NAME}/armnes_arcade_libretro.so "${PKG_BUILD}"/

  mv "${PKG_BUILD}"/libretro/armnes_libretro.info "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/armnes_arcade_libretro.info "${PKG_BUILD}"/
}
