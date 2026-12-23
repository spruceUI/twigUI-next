# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_mos-lr"
PKG_VERSION="a4fabf3788fbb33545d6b1a41652c7704be6f122"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqMOS"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain retroarch"
PKG_LONGDESC="Watara Supervision, Gamate and VTech CreatiVision emulator for ARM and x86 handhelds (work in progress)"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_mos_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/arq_mos_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/arq_mos_libretro.info "${PKG_BUILD}"/
}
