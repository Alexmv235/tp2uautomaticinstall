#!/bin/bash
#
# Installer for Realtek 8811AU/8821AU Wi-Fi (TP-Link T2U Nano etc.)
# Works on Ubuntu 24.04 (Intel or AMD, desktop or laptop).
# Requires internet connection (via Ethernet or temporary Wi-Fi).
#

set -e

echo "=== Realtek 8811AU/8821AU Wi-Fi Driver Installer (Ubuntu 24.04) ==="

# Step 1: Update system
echo "[1/4] Updating package list..."
sudo apt update

# Step 2: Install required packages
echo "[2/4] Installing dependencies..."
sudo apt install -y dkms build-essential git

# Step 3: Clone driver source
WORKDIR="$HOME/rtl8811au-driver"
echo "[3/4] Cloning driver repository to $WORKDIR ..."
rm -rf "$WORKDIR"
git clone https://github.com/morrownr/8821au-20210708.git "$WORKDIR"

# Step 4: Install driver with DKMS
cd "$WORKDIR"
echo "[4/4] Installing driver using DKMS..."
sudo ./install-driver.sh

echo
echo "✅ Installation complete!"
echo "Reboot your system or run 'sudo modprobe 8821au' to activate the driver."
echo "You can check with: lsmod | grep 8821au"
