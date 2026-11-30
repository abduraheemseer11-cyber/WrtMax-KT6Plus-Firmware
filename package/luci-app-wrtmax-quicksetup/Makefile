include $(TOPDIR)/rules.mk

PKG_NAME:=luci-app-wrtmax-quicksetup
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

include $(INCLUDE_DIR)/package.mk

define Package/luci-app-wrtmax-quicksetup
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=WrtMax Quick Setup
  DEPENDS:=+luci-base
endef

define Package/luci-app-wrtmax-quicksetup/description
 WrtMax component
endef

define Build/Compile
endef

define Package/luci-app-wrtmax-quicksetup/install
	$(INSTALL_DIR) $(1)/usr/share/luci/menu.d
	$(INSTALL_DATA) $(CURDIR)/menu.json $(1)/usr/share/luci/menu.d/luci-app-wrtmax-quicksetup.json
	$(INSTALL_DIR) $(1)/www/luci-static/resources/view/wrtmax
	$(INSTALL_DATA) $(CURDIR)/htdocs/luci-static/resources/view/wrtmax/quicksetup.js $(1)/www/luci-static/resources/view/wrtmax/quicksetup.js
	$(INSTALL_DIR) $(1)/www/luci-static/resources/view/wrtmax
	$(INSTALL_DATA) $(CURDIR)/htdocs/luci-static/resources/view/wrtmax/quicksetup.js $(1)/www/luci-static/resources/view/wrtmax/quicksetup.js
endef

$(eval $(call BuildPackage,luci-app-wrtmax-quicksetup))
