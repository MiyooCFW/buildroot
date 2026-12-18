################################################################################
#
# NANO_J2ME
#
################################################################################

# Commit version of 2026/12/18 (after 0.5.68 release)
LIBRETRO_NANO_J2ME_VERSION = ed593d60736e2a64943c57617af2fb930e1ad59e
LIBRETRO_NANO_J2ME_SITE = https://github.com/lucinhu/nano_j2me.git
LIBRETRO_NANO_J2ME_SITE_METHOD = git
LIBRETRO_NANO_J2ME_LICENSE = MIT
LIBRETRO_NANO_J2ME_LICENSE_FILES = LICENSE


LIBRETRO_NANO_J2ME_CONF_ENV=CXX=$(TARGET_CXX) CC=$(TARGET_CC)
LIBRETRO_NANO_J2ME_CONF_OPTS=-DNJ_BUILD_LIBRETRO=ON
LIBRETRO_NANO_J2ME_CONF_OPTS+=-DCMAKE_BUILD_TYPE=Release
LIBRETRO_NANO_J2ME_MAKE_OPTS=nano_j2me_libretro
define LIBRETRO_NANO_J2ME_INSTALL_TARGET_CMDS
    mkdir -p "${BINARIES_DIR}/retroarch/cores"
		$(INSTALL) -D $(@D)/libretro/nano_j2me_libretro.so \
				${BINARIES_DIR}/retroarch/cores/nano_j2me_libretro.so
endef

$(eval $(cmake-package))
