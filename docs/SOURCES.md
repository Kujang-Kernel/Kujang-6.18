# Sources

## GKI kernel
- Mainline Android common tree: `https://android.googlesource.com/kernel/common`
- Branches available (verified):
  - `android17-6.18` → `58e1a36bc54d`
  - `android17-6.18-2026-12` → `5bdf44a6fa30` (monthly KMI, preferred starting point)
  - `android17-6.18-lts` → `3a182c7628ca`
  - `android17-6.18-kminext` → `a159ace18ca6`

Use the monthly KMI branch that matches the device's Android 17 / 6.18 build.

## U-Boot
- Upstream: `https://github.com/u-boot/u-boot.git`
- SM6150 board support is **not assumed** — a device-specific port is expected.
- The first deliverable is a bootable U-Boot with a working console, not Android.

## Device tree / board files
- `Kujang-Kernel/Kujang-6.1` → branch `kujang-6.1-hw` has earlier sweet DTS work
  (panel, touch, audio, thermal, Wi-Fi, BT). Reuse as reference, not as a drop-in.

## Root / hiding
- KernelSU `tiann/KernelSU` v3.3.2 publishes LKM `lkm-aarch64-android17-6.18_kernelsu.ko`.
- SUSFS: check for a matching `gki-android17-6.18` branch before porting; do not reuse the
  4.14 glue.

## Toolchain
- Use the Clang toolchain pinned by the GKI 6.18 tree (AOSP clang).
- Neutron Clang 19 / ZyC Clang 17 in the 4.14 project are **not** assumed to work here.
