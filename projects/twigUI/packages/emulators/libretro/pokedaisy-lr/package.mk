# SPDX-License-Identifier: GPL-3.0-or-later


PKG_NAME="pokedaisy-lr"
PKG_VERSION="1.5.2-pre1"
PKG_SHA256="ef28263d9cd3a5e152597aa496aa825a2ec774b93c35be6b4369b0ca9026c67c"
PKG_LICENSE="GPL-3.0-or-later"
PKG_SITE="https://github.com/thwonp/pokedaisy-lr"
PKG_URL="${PKG_SITE}/releases/download/plorpedaisy-${PKG_VERSION}/pokedaisy-libretro-${TARGET_ARCH}.zip"
PKG_SOURCE_DIR="pokedaisy-libretro-${TARGET_ARCH}"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="A Game Boy, Game Boy Color and GBA player, with a live companion for Pokémon games and ROM hacks."
PKG_TOOLCHAIN='manual'

makeinstall_target() {
  :
}