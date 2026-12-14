# Roadmap

Ordered by dependency. Each phase must be proven before the next one starts.

## Phase 0 — Foundation / U-Boot
- Find or port a U-Boot that runs on SM6150 (sweet).
- Confirm a serial/UART console and the ability to load a kernel.
- Keep a reliable way to recover from a bad boot (EDL / fastboot / recovery).

## Phase 1 — Prove kernel entry
- Boot GKI `android17-6.18` and demonstrate the kernel entry point is reached.
- Do not worry about display, storage or Android userspace yet.

## Phase 2 — Early framebuffer + QR log (game changer)
- Get an early framebuffer working so there is visual output before ADB exists.
- Build a **premature QR-code renderer** that can carry compressed log data.
- This is the milestone that makes all later debugging practical.

## Phase 3 — Mount / TEE / init / dtb
- Mount filesystems.
- Bring up TEE for decryption (FBE).
- Bring up `init`, `init2` and device-tree selection.

## Phase 4 — ADB
- ADB is expected only after the phases above. Use QR logs until then.

## Phase 5 — Root / hiding layer
- Port KernelSU v3.3.2 (native for `android17-6.18`) — no 4.14 backport hacks.
- Port SUSFS to the matching 6.18 GKI source.
- Verify manager reporting and banking detection only after a stable boot.

## Phase 6 — Device hardware (sweet)
- Panel / touch / audio / thermal / Wi-Fi / Bluetooth / charging.
- Reuse the device DTS work from `Kujang-Kernel/Kujang-6.1` where applicable.

## Rule
No step is considered done until it is proven on-device. Do not propagate to the 4.14
production branches from this project.
