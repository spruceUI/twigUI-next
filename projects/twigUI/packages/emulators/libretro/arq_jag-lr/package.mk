# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arq_jag-lr"
PKG_VERSION="f8c4f999d2325d117eec4f63efb43d8c6ae5264a"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/Arqulation/arqJAG"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Atari Jaguar and Jaguar CD emulator for ARM and x86 handhelds (work in progress)."
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/arq_jag_libretro.so
  cp "${PKG_BUILD}"/.${TARGET_NAME}/arq_jag_libretro.so "${PKG_BUILD}"/

  cp "${PKG_BUILD}"/libretro/arq_jag_libretro.info "${PKG_BUILD}"/
}
