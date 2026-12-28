#!/vendor/bin/sh

LOG_TAG="gen_product_props"
VERSION="1.0"
PRODUCT_BUILD_PROP="/odm/persist/fps/build.prop"

logcat_print() {
    local LEVEL="$1"
    shift
    local MSG="$*"
    echo "$MSG" | log -t "$LOG_TAG" -p "$LEVEL"
}

sh_version=`getprop persist.vendor.fp.gpp_ver`
if [ "$sh_version" == "$VERSION" ]; then
    logcat_print "I" "Product properties already set, skip execution"
    return
fi

# >>> Set FP-specific product properties
echo "FP product properties file version: $VERSION" > $PRODUCT_BUILD_PROP

# For product_name
#product_name="FP6_US"
cu_ref=`getprop ro.vendor.trace.cu_ref`
# Example: ODMS-2BALEU0-A
# Get 10th and 11th characters (0-indexed 9 and 10)
cu_code=${cu_ref:9:2}

if [ "$cu_code" == "EU" ]; then
    product_name="FP6"
elif [ "$cu_code" == "US" ]; then
    product_name="FP6_US"
else
    # Default fallback
    product_name="FP6"
fi

echo "ro.product.odm.name=$product_name" >> $PRODUCT_BUILD_PROP
echo "ro.product.vendor.name=$product_name" >> $PRODUCT_BUILD_PROP
echo "ro.product.vendor_dlkm.name=$product_name" >> $PRODUCT_BUILD_PROP

# >>> Set FP-specific product properties - end
sync
setprop persist.vendor.fp.gpp_ver $VERSION