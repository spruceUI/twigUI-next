# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_psx-lr"
PKG_VERSION="907a04ee1cee020b5ead338ed73c1b77565e95ab"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqPSX"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="PlayStation emulator for ARM and x86 handhelds and desktops (Mednafen-based accuracy, libretro core)."
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_psx_libretro.so
  cp "${PKG_BUILD}"/.${TARGET_NAME}/arq_psx_libretro.so "${PKG_BUILD}"/

  cp "${PKG_BUILD}"/libretro/arq_psx_libretro.info "${PKG_BUILD}"/
}
