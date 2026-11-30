include $(TOPDIR)/rules.mk

PKG_NAME:=luci-app-wrtmax
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

include $(INCLUDE_DIR)/package.mk

define Package/luci-app-wrtmax
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=WrtMax Dashboard
  DEPENDS:=+luci-base
endef

define Package/luci-app-wrtmax/description
 WrtMax component
endef

define Build/Compile
endef

define Package/luci-app-wrtmax/install
	$(INSTALL_DIR) $(1)/usr/share/rpcd/acl.d
	$(INSTALL_DATA) $(CURDIR)/files/usr/share/rpcd/acl.d/luci-app-wrtmax.json $(1)/usr/share/rpcd/acl.d/luci-app-wrtmax.json
	$(INSTALL_DIR) $(1)/usr/share/luci/menu.d
	$(INSTALL_DATA) $(CURDIR)/menu.json $(1)/usr/share/luci/menu.d/luci-app-wrtmax.json
	$(INSTALL_DIR) $(1)/www/luci-static/resources/view/wrtmax
	$(INSTALL_DATA) $(CURDIR)/htdocs/luci-static/resources/view/wrtmax/dashboard.js $(1)/www/luci-static/resources/view/wrtmax/dashboard.js
endef

$(eval $(call BuildPackage,luci-app-wrtmax))
