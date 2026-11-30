include $(TOPDIR)/rules.mk

PKG_NAME:=wrtmax-vlan
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

include $(INCLUDE_DIR)/package.mk

define Package/wrtmax-vlan
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=WrtMax safe VLAN helper
  DEPENDS:=+uci +ip-full
endef

define Package/wrtmax-vlan/description
 WrtMax component
endef

define Build/Compile
endef

define Package/wrtmax-vlan/install
	$(INSTALL_DIR) $(1)
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_DATA) $(CURDIR)/src/wrtmax-vlan $(1)/usr/sbin/wrtmax-vlan
endef

$(eval $(call BuildPackage,wrtmax-vlan))
