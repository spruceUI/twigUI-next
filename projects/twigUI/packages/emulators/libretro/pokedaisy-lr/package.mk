# SPDX-License-Identifier: GPL-3.0-or-later

PKG_NAME="pokedaisy-lr"
PKG_VERSION="1.7.2"
PKG_SHA256="475cf5390eeb60b71d814a2c3f06fd85d79696929128ce52f08f02e310a648de"
PKG_LICENSE="GPL-3.0-or-later"
PKG_SITE="https://pokedaisy.com"
PKG_URL="${PKG_SITE}/dl/v${PKG_VERSION}/pokedaisy-libretro-aarch64.zip"
PKG_SOURCE_DIR="pokedaisy-libretro-${TARGET_ARCH}"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="A Game Boy, Game Boy Color and GBA player, with a live companion for Pokémon games and ROM hacks."
PKG_TOOLCHAIN='manual'

makeinstall_target() {
  cp "${PKG_BUILD}"/info/*.info "${PKG_BUILD}"/
}