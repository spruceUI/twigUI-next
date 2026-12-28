# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_gba-lr"
PKG_VERSION="06ce1ec11cfb9dccd05b7ca287f622b181f3310a"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqGBA"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Game Boy Advance emulator built as a full recompiler, targeting speed and accuracy."
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_gba_libretro.so
  cp "${PKG_BUILD}"/.${TARGET_NAME}/arq_gba_libretro.so "${PKG_BUILD}"/

  cp "${PKG_BUILD}"/libretro/arq_gba_libretro.info "${PKG_BUILD}"/
}
