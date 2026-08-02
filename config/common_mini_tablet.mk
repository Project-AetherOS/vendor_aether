# Inherit mobile mini common Aether stuff
$(call inherit-product, vendor/aether/config/common_mobile_mini.mk)

# Inherit tablet common Aether stuff
$(call inherit-product, vendor/aether/config/tablet.mk)

$(call inherit-product, vendor/aether/config/telephony.mk)
