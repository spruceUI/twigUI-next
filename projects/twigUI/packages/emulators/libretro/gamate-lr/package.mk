# SPDX-License-Identifier: GPL-2.0-or-later

PKG_NAME="gamate-lr"
PKG_VERSION="8c7352e92c8f8d72c1162088837be0b323c28166"
PKG_LICENSE="MIT"
PKG_SITE="https://github.com/evolver79/nextui-gamate-pak"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Gamate (Bit Corporation, 1990) emulator pak for NextUI, with its own libretro core"
PKG_TOOLCHAIN="make"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/gamate_libretro.so
}
