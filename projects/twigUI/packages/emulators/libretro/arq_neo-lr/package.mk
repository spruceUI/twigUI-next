# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_neo-lr"
PKG_VERSION="50c15feb0757f57ca7c982d903d75b256981a8bb"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqNEO"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Neo Geo MVS, AES and CD emulator for ARM and x86 handhelds and desktops (work in progress)"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_neo_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/arq_neo_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/arq_neo_libretro.info "${PKG_BUILD}"/
}
