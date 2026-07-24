#!/usr/bin/env bash
# install.sh — Install the CSP launcher on Bazzite
#
# All files go to user-local directories. No root required.
# Usage: ./install.sh

set -euo pipefail

echo "Installing CSP launcher..."

# Check dependencies
for cmd in ssh notify-send flatpak; do
    if ! command -v "$cmd" &>/dev/null; then
        echo "Warning: '$cmd' is not installed. The launcher may not work correctly."
    fi
done

# Create directories (all user-local, no root needed)
mkdir -p ~/.local/bin
mkdir -p ~/.local/share/applications

# Install script
cp csp-toggle ~/.local/bin/
chmod +x ~/.local/bin/csp-toggle

# Generate .desktop file with correct home directory
cat > ~/.local/share/applications/csp-toggle.desktop << EOF
[Desktop Entry]
Version=1.0
Name=Clip Studio Paint
Comment=Start/stop the Clip Studio Paint VM on Terra
Exec=${HOME}/.local/bin/csp-toggle
Icon=applications-graphics
Terminal=false
Type=Application
Categories=Graphics;
EOF

echo "Done! 'Clip Studio Paint' should appear in your app menu."
echo ""
echo "Prerequisites:"
echo "  - SSH key-based auth to helios@terra (no password prompt)"
echo "  - Moonlight: flatpak install com.moonlight_stream.Moonlight"
echo "  - Tailscale running on both machines"
echo ""
echo "Usage:"
echo "  Click the icon to start/stop the VM"
echo "  Moonlight launches automatically when the VM starts"
