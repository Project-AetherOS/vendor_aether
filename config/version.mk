PRODUCT_VERSION_MAJOR = 16
PRODUCT_VERSION_MINOR = 2

# Increase Aether Version with each major release.
AETHER_VERSION_DISPLAY := 1.0-Alpha
AETHER_VERSION_BASE := 1.0
AETHER_CODENAME := Alpha
AETHER_BUILD_TYPE ?= Unofficial
AETHER_BUILD_DATE := $(shell date -u +%Y%m%d)

CURRENT_DEVICE := $(shell echo "$(TARGET_PRODUCT)" | cut -d'_' -f 2,3)
OFFICIAL_MAINTAINERS := $(shell cat aether-maintainers/aether.maintainers)
OFFICIAL_DEVICES := $(shell cat aether-maintainers/aether.devices)

ifeq ($(findstring $(LINEAGE_BUILD), $(OFFICIAL_DEVICES)),)
  # Device not listed as official
  AETHER_BUILD_TYPE := UNOFFICIAL
else
  # Check if builder is an official maintainer
  ifeq ($(findstring $(AETHEROS_MAINTAINER), $(OFFICIAL_MAINTAINERS)),)
    # Builder not an official maintainer, warn and set unofficial
    $(warning **********************************************************************)
    $(warning *   There is already an official maintainer for $(LINEAGE_BUILD)    *)
    $(warning *              Setting build type to UNOFFICIAL                      *)
    $(warning **********************************************************************)
    AETTHER_BUILD_TYPE := UNOFFICIAL
  else
    # Official maintainer building official device
    AETHER_BUILD_TYPE := OFFICIAL
  endif
endif

# Enforce official build for official maintainers on official devices
ifeq ($(AETTHER_BUILD_TYPE), OFFICIAL)
  ifeq ($(findstring $(LINEAGE_BUILD), $(OFFICIAL_DEVICES)),)
    # Shouldn't reach here, error for unexpected situation
    $(error **********************************************************)
    $(error *     A violation has been detected, aborting build      *)
    $(error **********************************************************)
  endif
endif

# GMS
WITH_GMS ?= false
ifeq ($(WITH_GMS),true)
    $(call inherit-product, vendor/gms/products/gms.mk)
    AETHER_PACKAGE_TYPE := GAPPS
else
    AETHER_PACKAGE_TYPE := VANILLA
endif

# Internal version
LINEAGE_VERSION := AetherOS-$(AETHER_VERSION_BASE)-$(AETHER_CODENAME)-$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(AETHER_PACKAGE_TYPE)-$(shell date +%Y%m%d-%H%M)-$(LINEAGE_BUILD)-$(AETHER_BUILD_TYPE)

# Display version
LINEAGE_DISPLAY_VERSION := AetherOS-$(AETHER_VERSION_BASE)-$(AETHER_CODENAME)-$(AETHER_PACKAGE_TYPE)-$(LINEAGE_BUILD)-$(AETHER_BUILD_TYPE)-$(shell date +%Y%m%d-%H%M)

# LineageOS version properties
PRODUCT_SYSTEM_PROPERTIES += \
    ro.aether.version=$(LINEAGE_VERSION) \
    ro.aether.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.aether.build.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.modversion=$(AETHER_VERSION) \
    ro.aether.packagetype=$(AETHER_PACKAGE_TYPE) \
    ro.aether.version_display=$(AETHER_VERSION_DISPLAY) \
    ro.aether.version.base=$(AETHER_VERSION_BASE) \
    ro.aetheros.maintainer=$(AETHEROS_MAINTAINER) \
    ro.aether.codename=$(AETHER_CODENAME) \
    ro.aether.buildtype=$(AETHER_BUILD_TYPE)
