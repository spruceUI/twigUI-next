# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_pckt-lr"
PKG_VERSION="158186214cda7d2aa357a0e98d368d95c4dd8465"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqPCKT"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="WonderSwan emulator for ARM and x86 handhelds, with more small handhelds to follow (work in progress)."
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_pckt_libretro.so
  cp "${PKG_BUILD}"/.${TARGET_NAME}/arq_pckt_libretro.so "${PKG_BUILD}"/

  cp "${PKG_BUILD}"/libretro/arq_pckt_libretro.info "${PKG_BUILD}"/
}
