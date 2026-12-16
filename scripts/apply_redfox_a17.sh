#!/usr/bin/env bash
set -e

echo "=== 1. Fetching Doze-off patches-17 ==="
rm -rf /tmp/doze_patches
git clone --depth=1 -b patches-17 https://github.com/Doze-off/patches /tmp/doze_patches

for group in trebledroid personal; do
  if [ -d "/tmp/doze_patches/patches/$group" ]; then
    for dir in /tmp/doze_patches/patches/$group/*; do
      proj=$(basename "$dir" | tr _ /)
      if [ -d "$proj" ]; then
        echo "Applying $group patches to $proj..."
        git -C "$proj" am /tmp/doze_patches/patches/$group/$(basename "$dir")/*.patch || git -C "$proj" am --abort
      fi
    done
  fi
done

echo "=== 2. Preparing microG (GmsCore) + Stock Google Play Store (Phonesky.apk) overlay ==="
mkdir -p vendor/redfox_microg/prebuilt/priv-app/GmsCore vendor/redfox_microg/prebuilt/priv-app/Phonesky vendor/redfox_microg/prebuilt/etc/permissions
GMS_URL=$(curl -s https://https://github.com | grep browser_download_url | grep "com.google.android.gms-.*-hw.apk" | head -n 1 | cut -d "\"" -f 4)
if [ -n "$GMS_URL" ]; then
  curl -L "$GMS_URL" -o vendor/redfox_microg/prebuilt/priv-app/GmsCore/GmsCore.apk
fi
echo "Note: Place your verified stock Phonesky.apk into vendor/redfox_microg/prebuilt/priv-app/Phonesky/Phonesky.apk before lunch."
