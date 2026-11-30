include $(TOPDIR)/rules.mk

PKG_NAME:=wrtmax-cpumonitor
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

include $(INCLUDE_DIR)/package.mk

define Package/wrtmax-cpumonitor
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=WrtMax CPU telemetry
  DEPENDS:=+busybox
endef

define Package/wrtmax-cpumonitor/description
 WrtMax component
endef

define Build/Compile
endef

define Package/wrtmax-cpumonitor/install
	$(INSTALL_DIR) $(1)
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_DATA) $(CURDIR)/src/wrtmax-cpu $(1)/usr/sbin/wrtmax-cpu
endef

$(eval $(call BuildPackage,wrtmax-cpumonitor))
