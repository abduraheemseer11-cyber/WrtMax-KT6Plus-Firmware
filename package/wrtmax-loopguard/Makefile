include $(TOPDIR)/rules.mk

PKG_NAME:=wrtmax-loopguard
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

include $(INCLUDE_DIR)/package.mk

define Package/wrtmax-loopguard
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=WrtMax bridge loop status
  DEPENDS:=+bridge
endef

define Package/wrtmax-loopguard/description
 WrtMax component
endef

define Build/Compile
endef

define Package/wrtmax-loopguard/install
	$(INSTALL_DIR) $(1)
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_DATA) $(CURDIR)/src/wrtmax-loopguard $(1)/usr/sbin/wrtmax-loopguard
endef

$(eval $(call BuildPackage,wrtmax-loopguard))
