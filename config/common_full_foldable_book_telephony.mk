# Inherit mobile full common Aether stuff
$(call inherit-product, vendor/aether/config/common_mobile_full.mk)

# Enable support of one-handed mode
PRODUCT_PRODUCT_PROPERTIES += \
    ro.support_one_handed_mode?=true

# Inherit tablet common Aether stuff
$(call inherit-product, vendor/aether/config/tablet.mk)

$(call inherit-product, vendor/aether/config/telephony.mk)

PRODUCT_PACKAGE_OVERLAYS += vendor/aether/overlay/foldable_book
