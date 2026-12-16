# RedFox VoltageOS 17 GSI (Vanilla + microG + Stock Play Store)

## Credits & Upstream Attribution
- Built upon open-source Treble patches (`patches-17`) and device trees by **Doze-off** (https://github.com/Doze-off).
- Core Treble compatibility layer by **TrebleDroid** (https://github.com/TrebleDroid).
- ROM base by **VoltageOS** (`17` / `android-17.0.0_r1`).

## Variant & Features
- **Target**: `treble_arm64_bvN` (**Strictly Vanilla — NO heavy GApps**).
- **Google Services Replacement**: **microG (`GmsCore`) + Stock Google Play Store (`Phonesky.apk`)** with Signature Spoofing.
- **Root**: External via **RedFox Kernel (KernelSU Next)** (no `su` binary baked into `system.img`).
- **Recommended Deployment**: Boot safely via **DSU Sideloader** without modifying stock `super` / Moto UI.

> ⚠️ **Disclaimer**: Experimental build recipes for Android 17 GSI. Always test via **DSU Sideloader** first. No warranty.
