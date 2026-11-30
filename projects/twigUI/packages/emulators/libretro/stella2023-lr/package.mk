################################################################################
#      This file is part of OpenELEC - http://www.openelec.tv
#      Copyright (C) 2009-2012 Stephan Raue (stephan@openelec.tv)
#      Copyright (C) 2023 JELOS (https://github.com/JustEnoughLinuxOS)
#
#  This Program is free software; you can redistribute it and/or modify
#  it under the terms of the GNU General Public License as published by
#  the Free Software Foundation; either version 2, or (at your option)
#  any later version.
#
#  This Program is distributed in the hope that it will be useful,
#  but WITHOUT ANY WARRANTY; without even the implied warranty of
#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
#  GNU General Public License for more details.
#
#  You should have received a copy of the GNU General Public License
#  along with OpenELEC.tv; see the file COPYING.  If not, write to
#  the Free Software Foundation, 51 Franklin Street, Suite 500, Boston, MA 02110, USA.
#  http://www.gnu.org/copyleft/gpl.html
################################################################################

PKG_NAME="stella2023-lr"
PKG_VERSION="ba52c43b9eda950eb0c0eec69cda9b17dee8c39b"
PKG_LICENSE="GPL2"
PKG_SITE="https://github.com/libretro/stella2023"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain core-info"
PKG_LONGDESC="A multi-platform Atari 2600 Emulator"
PKG_TOOLCHAIN="make"

pre_configure_target() {
	PKG_MAKE_OPTS_TARGET=" -C ${PKG_BUILD}/src/os/libretro -f Makefile platform=aarch64"
}

makeinstall_target() {
  LR_SO="${PKG_BUILD}"/src/os/libretro/stella2023_libretro.so

  ${STRIP} "${LR_SO}"
  mv "${LR_SO}" "${PKG_BUILD}"/
}

