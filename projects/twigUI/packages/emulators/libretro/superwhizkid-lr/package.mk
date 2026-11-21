# SPDX-License-Identifier: GPL-2.0-or-later

PKG_NAME="superwhizkid-lr"
PKG_VERSION="8a518ad994c8eb3856b9a4454afab0ee192dcca5"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/ryanmsartor/superwhizkid"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="A Gamate libretro core"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/superwhizkid_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/superwhizkid_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/superwhizkid_libretro.info "${PKG_BUILD}"/
}
