#!/bin/bash

# This script will install necessary ALSA packages and apply a kernel option
# to fix the stereo sound on Huawei MateBook X laptops.

echo "This script will:
- Install necessary ALSA packages.
- Fix the stereo sound issue on Huawei MateBook X laptops.
"
echo "This script requires sudo privileges."
echo ""

# Update package lists
echo "Step 1: Updating package lists..."
sudo apt-get update

# Install alsa-utils and alsa-tools
echo "Step 2: Installing necessary ALSA packages..."
sudo apt-get install --reinstall alsa-utils alsa-tools -y

# Create the alsa-fix.conf file with the correct model option
echo "Step 3: Applying the Huawei-specific kernel option for sound..."
echo "options snd-hda-intel model=huawei-mbx-stereo" | sudo tee /etc/modprobe.d/alsa-fix.conf

echo "Done! The fix has been applied."
echo "Step 4: You must now reboot your system for the changes to take effect."
echo "Press Enter to reboot now, or Ctrl+C to cancel."
read -p ""

# Reboot the system
sudo reboot
