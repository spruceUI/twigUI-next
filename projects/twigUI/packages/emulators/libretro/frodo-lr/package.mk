# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2024-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="frodo-lr"
PKG_VERSION="891d20102a8894dd4fce73fb8bd2f623483fd05f"
PKG_LICENSE="Non-commercial"
PKG_SITE="https://github.com/libretro/frodo-libretro"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain retroarch core-info"
PKG_LONGDESC="Commodore C64 emulator."

makeinstall_target() {
  cp "$(get_build_dir core-info)"/frodo_libretro.info "${PKG_BUILD}"/
  ${STRIP} "${PKG_BUILD}"/frodo_libretro.so
}
