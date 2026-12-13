# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2024-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="beetle-pce-fast-lr"
PKG_VERSION="2de1ce1c3f237b161c126c54ba407990bb86d1e9"
PKG_SHA256="6a6846f6d3b25d5883b23a80b78ea968127b306c36e21c9499a3b5be00f6831a"
PKG_LICENSE="GPL-2.0-or-later"
PKG_SITE="https://github.com/libretro/beetle-pce-fast-libretro"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain retroarch core-info"
PKG_LONGDESC="Standalone port of Mednafen PCE Fast to libretro."

makeinstall_target() {
  cp "$(get_build_dir core-info)"/mednafen_pce_fast_libretro.info "${PKG_BUILD}"/
  ${STRIP} "${PKG_BUILD}"/mednafen_pce_fast_libretro.so
}
