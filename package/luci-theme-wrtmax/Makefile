include $(TOPDIR)/rules.mk

PKG_NAME:=luci-theme-wrtmax
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

include $(INCLUDE_DIR)/package.mk

define Package/luci-theme-wrtmax
  SECTION:= luci
  CATEGORY:= LuCI
  SUBMENU:=5. Themes
  TITLE:=WrtMax dark theme assets
  DEPENDS:=+luci-base
endef

define Build/Compile
endef

define Package/luci-theme-wrtmax/install
	$(INSTALL_DIR) $(1)/www/luci-static/wrtmax
	$(INSTALL_DATA) $(CURDIR)/htdocs/luci-static/wrtmax/* $(1)/www/luci-static/wrtmax/
endef
$(eval $(call BuildPackage,luci-theme-wrtmax))
