#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

chmod +x "$SCRIPT_DIR/StopNvidiaInArch.sh"
sudo cp "$SCRIPT_DIR/StopNvidiaInArch.sh" /usr/bin/StopNvidiaInArch.sh
sudo cp "$ROOT_DIR/systemd/StopNvidiaInArch.service" /etc/systemd/system/StopNvidiaInArch.service
sudo systemctl enable --now StopNvidiaInArch.service
sudo systemctl status StopNvidiaInArch.service --no-pager
