# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2024-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arduous-lr"
PKG_VERSION="798e3950f1de7c69455bc988d55eafeebac5a1eb"
PKG_LICENSE="GPL-3.0-or-later"
PKG_SITE="https://github.com/libretro/arduous"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain retroarch core-info"
PKG_LONGDESC="A Libretro emulator core for the Arduboy"

makeinstall_target() {
  cp "$(get_build_dir core-info)"/arduous_libretro.info "${PKG_BUILD}"/

  LR_SO="${PKG_BUILD}"/.${TARGET_NAME}/arduous_libretro.so
  ${STRIP} "${LR_SO}"

  mv "${LR_SO}" "${PKG_BUILD}"/
}
