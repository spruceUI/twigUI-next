# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_nds-lr"
PKG_VERSION="798760bf7a04bb5d6a12122b7d915d69ba4ca009"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqNDS"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Nintendo DS emulator for ARM and x86 handhelds (work in progress)"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_nds_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/arq_nds_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/arq_nds_libretro.info "${PKG_BUILD}"/
}
