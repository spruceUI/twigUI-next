# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_atr-lr"
PKG_VERSION="1b01aa0dd55faee9f59c7dba76593bda3f42fff8"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqATR"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Atari 2600, 5200, 7800 and Lynx emulator for ARM and x86 handhelds, written from the ground up (libretro core)"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_atr_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/arq_atr_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/arq_atr_libretro.info "${PKG_BUILD}"/
}
