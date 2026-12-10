#!/bin/bash

set -e

# The user the player should run as (works with or without sudo)
INSTALL_USER="${SUDO_USER:-$(id -un)}"

echo "Installing FFmpeg scanner audio player for user: $INSTALL_USER"

sudo apt update
sudo apt install -y ffmpeg

echo "Installing playstream.sh..."
sudo cp playstream.sh /usr/local/bin/playstream.sh
sudo chmod +x /usr/local/bin/playstream.sh

echo "Installing systemd service..."
sed "s/__USER__/$INSTALL_USER/" systemd/streamplayer.service | sudo tee /etc/systemd/system/streamplayer.service > /dev/null

echo "Reloading systemd..."
sudo systemctl daemon-reload
sudo systemctl enable streamplayer.service
sudo systemctl restart streamplayer.service

echo "Done."
echo "Check status with: systemctl status streamplayer.service"
echo "View logs with:    journalctl -u streamplayer -f"
