# Changelog

This fork of [paolo-de-marinis/omen-acpi](https://github.com/paolo-de-marinis/omen-acpi)
drops the original CachyOS and Limine installer. `omen-acpi` now installs the
upstream S5 DSDT override as a rEFInd menu entry on a Debian-based system.

The menu title prefix defaults to `KUbuntu` and can be changed with
`--title`. The installed entry is always `{prefix} {kernel} omen-acpi`.
`repair` and `sync` refresh the kernel segment from the installed prefix.

## Unreleased

- Add `sync` and optional automatic kernel/initrd refresh via a systemd boot
  oneshot and an initramfs `post-update.d` hook. The hook passes
  `--kernel <version>` so a newly installed kernel retargets the custom icon
  before reboot, including while still booted from that icon.
- `repair` / `sync` accept `--kernel` and retitle for the target kernel;
  manifests store `BASE_TITLE` and `STOCK_SHA256`.
- Add `--yes` to skip confirmation on `repair`, `sync`, and `remove`.
- Menu entries use `{prefix} {kernel} omen-acpi` (default prefix `KUbuntu`).
- The login DSDT check also notifies when the NVIDIA driver did not load,
  when the kernel log shows an NVIDIA API mismatch, or when a live
  `nvidia-smi` query fails.
