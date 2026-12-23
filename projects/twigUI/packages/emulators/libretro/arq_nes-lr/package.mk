# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_nes-lr"
PKG_VERSION="207b6aea4e2bf7c33250d65c10e4668acd1850c6"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqNES"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="NES emulator for ARM and x86 handhelds"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_nes_libretro.so
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_nes_arcade_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/arq_nes_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/.${TARGET_NAME}/arq_nes_arcade_libretro.so "${PKG_BUILD}"/

  mv "${PKG_BUILD}"/libretro/arq_nes_libretro.info "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/arq_nes_arcade_libretro.info "${PKG_BUILD}"/
}
