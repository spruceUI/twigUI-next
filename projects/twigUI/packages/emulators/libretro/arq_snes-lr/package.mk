# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_snes-lr"
PKG_VERSION="7841ccccd6eba4e5e89150fedd36bdf8511ecbe8"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqSNES"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="SNES emulator for ARM and x86 handhelds"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_snes_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/arq_snes_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/arq_snes_libretro.info "${PKG_BUILD}"/
}
