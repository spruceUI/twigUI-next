# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="armsnes-lr"
PKG_VERSION="eae880edb6652e400893673b879c147c6e79f262"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqSNES"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="SNES emulator for ARM and x86 handhelds"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/armsnes_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/armsnes_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/armsnes_libretro.info "${PKG_BUILD}"/
}
