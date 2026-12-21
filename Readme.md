# StopNvidiaInArch

Disable discrete NVIDIA GPUs on Arch and Manjaro via `acpi_call` and a systemd unit to extend battery life and eliminate hybrid-graphics boot hangs.

## Layout

- `scripts/DisableNvidia.sh`: Installs and enables the service automatically
- `scripts/StopNvidiaInArch.sh`: ACPI power-off script executed at boot
- `systemd/StopNvidiaInArch.service`: systemd unit configuration
- `images/systemctlstatus.png`: Expected service status output

## Quick Start

```bash
chmod +x scripts/DisableNvidia.sh
./scripts/DisableNvidia.sh
```
