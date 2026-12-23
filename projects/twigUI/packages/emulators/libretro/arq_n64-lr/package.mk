# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_n64-lr"
PKG_VERSION="88239f407d94553fd067ec7e863e2712631d5125"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqN64"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="A lean, low-level Nintendo 64 libretro core, with its own standalone app, for x86-64 and ARM handhelds"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_n64_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/arq_n64_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/arq_n64_libretro.info "${PKG_BUILD}"/
}
