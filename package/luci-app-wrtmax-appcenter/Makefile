include $(TOPDIR)/rules.mk

PKG_NAME:=luci-app-wrtmax-appcenter
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

include $(INCLUDE_DIR)/package.mk

define Package/luci-app-wrtmax-appcenter
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=WrtMax App Center
  DEPENDS:=+luci-base
endef

define Package/luci-app-wrtmax-appcenter/description
 WrtMax component
endef

define Build/Compile
endef

define Package/luci-app-wrtmax-appcenter/install
	$(INSTALL_DIR) $(1)/usr/share/luci/menu.d
	$(INSTALL_DATA) $(CURDIR)/menu.json $(1)/usr/share/luci/menu.d/luci-app-wrtmax-appcenter.json
	$(INSTALL_DIR) $(1)/www/luci-static/resources/view/wrtmax
	$(INSTALL_DATA) $(CURDIR)/htdocs/luci-static/resources/view/wrtmax/appcenter.js $(1)/www/luci-static/resources/view/wrtmax/appcenter.js
	$(INSTALL_DIR) $(1)/www/luci-static/resources/view/wrtmax
	$(INSTALL_DATA) $(CURDIR)/htdocs/luci-static/resources/view/wrtmax/appcenter.js $(1)/www/luci-static/resources/view/wrtmax/appcenter.js
endef

$(eval $(call BuildPackage,luci-app-wrtmax-appcenter))
