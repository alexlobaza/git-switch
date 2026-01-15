#!/usr/bin/env bash

# Installation script for git-switch

set -e

INSTALL_DIR="/usr/local/bin"
SCRIPT_NAME="git-switch"

echo "🔑 Installing git-switch..."
echo ""

# Check if running with sudo/root for system-wide install
if [[ $EUID -ne 0 ]]; then
    echo "Note: Installing to user directory instead of system-wide"
    echo "For system-wide installation, run: sudo ./install.sh"
    echo ""
    INSTALL_DIR="$HOME/.local/bin"
    mkdir -p "$INSTALL_DIR"
fi

# Copy the script
cp "$SCRIPT_NAME" "$INSTALL_DIR/$SCRIPT_NAME"
chmod +x "$INSTALL_DIR/$SCRIPT_NAME"

echo "✓ Installed git-switch to $INSTALL_DIR/$SCRIPT_NAME"
echo ""

# Check if install directory is in PATH
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo "⚠️  Warning: $INSTALL_DIR is not in your PATH"
    echo ""
    echo "Add this line to your ~/.bashrc or ~/.zshrc:"
    echo "    export PATH=\"\$PATH:$INSTALL_DIR\""
    echo ""
else
    echo "✓ $INSTALL_DIR is already in your PATH"
    echo ""
fi

echo "🎉 Installation complete!"
echo ""
echo "Usage:"
echo "  git-switch              # List all SSH keys"
echo "  git-switch <key-name>   # Switch to a key"
echo "  git-switch help         # Show help"
echo ""
