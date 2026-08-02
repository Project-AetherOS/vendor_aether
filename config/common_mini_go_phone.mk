# Set Lineage specific identifier for Android Go enabled products
PRODUCT_TYPE := go

# Inherit mini common Aether stuff
$(call inherit-product, vendor/aether/config/common_mini_phone.mk)
