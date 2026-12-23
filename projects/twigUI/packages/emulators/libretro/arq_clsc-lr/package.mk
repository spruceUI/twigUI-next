# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_clsc-lr"
PKG_VERSION="4f25400ee538b1af2cd6de32e7bb6220325176cf"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqCLSC"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Mattel Intellivision emulator for ARM and x86 handhelds, with more classic consoles to follow (work in progress)"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_clsc_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/arq_clsc_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/arq_clsc_libretro.info "${PKG_BUILD}"/
}
