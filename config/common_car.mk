# Inherit common Aether stuff
$(call inherit-product, vendor/aether/config/common.mk)

# Inherit Lineage car device tree
$(call inherit-product, device/lineage/car/lineage_car.mk)
