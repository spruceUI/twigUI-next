# SPDX-License-Identifier: GPL-2.0-or-later

PKG_NAME="superwhizkid-lr"
PKG_VERSION="0.8.1"
PKG_SHA256="32e03346d97bcda63a0a2e6801c867763c738538fa090577b27afdbf123a3c0b"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/ryanmsartor/superwhizkid"
PKG_URL="${PKG_SITE}/releases/download/v${PKG_VERSION}/superwhizkid.zip"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="A Gamate libretro core"
PKG_TOOLCHAIN="manual"

unpack() {
  mkdir -p ${PKG_BUILD}
  cd "${PKG_BUILD}"
  unzip "${SOURCES}/${PKG_NAME}/${PKG_SOURCE_NAME}"
}

makeinstall_target() {
  mv "${PKG_BUILD}"/cores64/superwhizkid_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/info/superwhizkid_libretro.info "${PKG_BUILD}"/
}
