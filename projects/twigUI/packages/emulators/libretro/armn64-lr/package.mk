# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="armn64-lr"
PKG_VERSION="10141dbe40067bc9f96442a4d5bbfae4d9f1493f"
PKG_LICENSE="GPLv2"
PKG_SITE="https://github.com/MagnominusGit/armN64"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="A lean, low-level Nintendo 64 libretro core, with its own standalone app, for x86-64 and ARM handhelds"
PKG_TOOLCHAIN="cmake"

makeinstall_target() {
  ${STRIP} "${PKG_BUILD}"/.${TARGET_NAME}/armn64_libretro.so

  mv "${PKG_BUILD}"/.${TARGET_NAME}/armn64_libretro.so "${PKG_BUILD}"/
  mv "${PKG_BUILD}"/libretro/armn64_libretro.info "${PKG_BUILD}"/
}
