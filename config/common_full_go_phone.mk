# Set Lineage specific identifier for Android Go enabled products
PRODUCT_TYPE := go

# Inherit full common Aether stuff
$(call inherit-product, vendor/aether/config/common_full_phone.mk)
