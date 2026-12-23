# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_sat-lr"
PKG_VERSION="d33fc7747263f73fe3132a746fd66cc36ddff8e7"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqSAT"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Sega Saturn emulator for ARM and x86 handhelds and desktops (Mednafen-based accuracy, libretro core)."
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_sat_libretro.so
  cp "${PKG_BUILD}"/.${TARGET_NAME}/arq_sat_libretro.so "${PKG_BUILD}"/

  cp "${PKG_BUILD}"/libretro/arq_sat_libretro.info "${PKG_BUILD}"/
}
