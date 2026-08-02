# Inherit mobile full common Aether stuff
$(call inherit-product, vendor/aether/config/common_mobile_full.mk)

# Inherit tablet common Aether stuff
$(call inherit-product, vendor/aether/config/tablet.mk)

$(call inherit-product, vendor/aether/config/telephony.mk)
