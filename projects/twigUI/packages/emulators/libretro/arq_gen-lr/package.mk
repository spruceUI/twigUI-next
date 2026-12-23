# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_gen-lr"
PKG_VERSION="0fbdd6325cb0edfd93fd468141492c7c9fbc2a5a"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqGEN"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Sega Master System, Game Gear, SG-1000, Mega Drive, Mega CD and 32X emulator for ARM and x86 handhelds, ported from ares."
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_gen_libretro.so
  cp "${PKG_BUILD}"/.${TARGET_NAME}/arq_gen_libretro.so "${PKG_BUILD}"/

  cp "${PKG_BUILD}"/libretro/arq_gen_libretro.info "${PKG_BUILD}"/
}
