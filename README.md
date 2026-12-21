<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./assets/banner-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="./assets/banner-light.svg">
    <img alt="StopNvidiaInArch" src="./assets/banner-dark.svg" width="100%">
  </picture>
</div>

# StopNvidiaInArch

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)
[![CI](https://github.com/radix007/StopNvidiaInArch/actions/workflows/ci.yml/badge.svg)](.github/workflows/ci.yml)

Disable discrete NVIDIA GPUs on Arch Linux and Manjaro laptops via `acpi_call` and a `systemd` oneshot service to extend battery life, reduce heat, and eliminate hybrid-graphics boot hangs.

---


## Service Install & Verification Preview

<p align="center">
  <img src="./assets/demo-preview.svg" alt="StopNvidiaInArch — Service Install & Verification Preview" width="100%">
</p>

## Why Hybrid Graphics Need `acpi_call`

Many laptops with **Intel/AMD integrated graphics + discrete NVIDIA Optimus GPUs** leave the discrete GPU powered on at boot even when no proprietary driver or PRIME render offload is active. This causes:

- Rapid battery drain and elevated idle temperatures
- Boot freezes or shutdown hangs caused by uninitialized PCIe/NVIDIA power states

`StopNvidiaInArch.sh` probes known ACPI `_OFF` / `_PS3` / `DOFF` methods via `/proc/acpi/call` to power down the discrete GPU cleanly on boot.

---

## Prerequisites

1. Install the `acpi_call` kernel module for your kernel (for example on Arch Linux):
   ```bash
   sudo pacman -S acpi_call
   ```
   *(Or `acpi_call-dkms` if using a custom/LTS kernel.)*
2. Ensure the module loads at boot:
   ```bash
   echo "acpi_call" | sudo tee /etc/modules-load.d/acpi_call.conf
   sudo modprobe acpi_call
   ```

---

## Quick Start

```bash
chmod +x scripts/DisableNvidia.sh
./scripts/DisableNvidia.sh
```

`DisableNvidia.sh` installs `scripts/StopNvidiaInArch.sh` to `/usr/bin/StopNvidiaInArch.sh`, copies `systemd/StopNvidiaInArch.service` to `/etc/systemd/system/StopNvidiaInArch.service`, and enables and starts the unit.

---

## systemd Verification

The unit runs as `Type=oneshot` with `RemainAfterExit=yes` after `multi-user.target`. Verify it is active:

```bash
sudo systemctl status StopNvidiaInArch.service
journalctl -u StopNvidiaInArch.service -b --no-pager
```

Expected status output:

![systemctl status output](images/systemctlstatus.png)

---

## Repository Layout

- [scripts/DisableNvidia.sh](scripts/DisableNvidia.sh) — Installer that deploys the script and enables the systemd service
- [scripts/StopNvidiaInArch.sh](scripts/StopNvidiaInArch.sh) — Hardened ACPI power-off script executed at boot
- [systemd/StopNvidiaInArch.service](systemd/StopNvidiaInArch.service) — `systemd` oneshot unit configuration
- [images/systemctlstatus.png](images/systemctlstatus.png) — Reference `systemctl status` output

---

## Contributing & License

- See [Contributing.md](Contributing.md) for contribution guidelines.
- Licensed under the GNU General Public License v3.0 — see [LICENSE](LICENSE).
