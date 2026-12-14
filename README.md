# Kujang 6.18

Fresh-foundation Kujang kernel project for **Redmi Note 10 Pro (sweet / SM6150)** based on
**GKI `android17-6.18`** with **U-Boot** bring-up.

This is a **separate project**. The stable 4.14 Kujang kernel
(`Kujang-Kernel/Kujang_Kernel_Sweet`) is untouched and remains the daily-driver build.

## Why this exists

Porting newer KernelSU/SUSFS driver trees (v3.3.2+, 160 files) into the 4.14 kernel
requires rewriting core kernel APIs (SELinux state, file_operations, seccomp, fsnotify, etc.).
The clean path is a new foundation on a newer GKI base, exactly as advised in the
development chat:

> "Definitely need a foundation... U-Boot is your friend."
> Milestones: prove kernel entry → early framebuffer + QR log → mount/TEE/init → dtb → ADB.

See [docs/ROADMAP.md](docs/ROADMAP.md) and [docs/SOURCES.md](docs/SOURCES.md).

## Status

| Phase | Status |
|---|---|
| Repo bootstrap | Done |
| U-Boot / kernel entry | Not started |
| Early framebuffer + QR log | Not started |
| Mount / TEE / init / dtb | Not started |
| ADB | Not started |
| KernelSU v3.3.2 + SUSFS port | Not started |
| Panel / touch / audio / thermal / Wi-Fi for sweet | Not started |

**Not bootable yet.** No flashable ZIP is produced from this repo.

## Related repos

- `Kujang-Kernel/Kujang_Kernel_Sweet` — stable 4.14 production kernel (do not disturb)
- `Kujang-Kernel/Kujang-6.1` — earlier 6.1 attempt (currently stuck at splashscreen)
- `Kujang-Kernel/Kujang-KernelSU-SUSFS` — offline driver snapshot/reference
