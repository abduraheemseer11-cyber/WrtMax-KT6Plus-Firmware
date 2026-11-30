include $(TOPDIR)/rules.mk

PKG_NAME:=wrtmax-core
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

include $(INCLUDE_DIR)/package.mk

define Package/wrtmax-core
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=WrtMax core status service
  DEPENDS:=+busybox
endef

define Package/wrtmax-core/description
 WrtMax component
endef

define Build/Compile
endef

define Package/wrtmax-core/install
	$(INSTALL_DIR) $(1)
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_DATA) $(CURDIR)/src/wrtmax-status $(1)/usr/sbin/wrtmax-status
	$(INSTALL_DIR) $(1)/usr/share/rpcd/acl.d
	$(INSTALL_DATA) $(CURDIR)/src/wrtmax-rpc.json $(1)/usr/share/rpcd/acl.d/wrtmax.json
endef

$(eval $(call BuildPackage,wrtmax-core))
