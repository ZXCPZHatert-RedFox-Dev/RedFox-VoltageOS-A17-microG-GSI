#!/usr/bin/env bash
set -e

mkdir -p ~/voltage17_gsi && cd ~/voltage17_gsi
repo init -u https://github.com/VoltageOS/manifest -b 17 --git-lfs --depth=1
mkdir -p .repo/local_manifests
cp /tmp/voltage17/local_manifests/redfox_treble.xml .repo/local_manifests/
repo sync -c --force-sync --no-tags --no-clone-bundle -j$(nproc)

bash /tmp/voltage17/scripts/apply_redfox_a17.sh

cd device/phh/treble && bash generate.sh voltage && cd ../../..
source build/envsetup.sh
lunch treble_arm64_bvN-bp2a-userdebug || lunch treble_arm64_bvN-userdebug
mka systemimage
xz -T0 -9 -c out/target/product/tdgsi_arm64_ab/system.img > VoltageOS-17-Vanilla-microG-arm64-bvN.img.xz
echo "Done! Output ready for DSU Sideloader: VoltageOS-17-Vanilla-microG-arm64-bvN.img.xz"
