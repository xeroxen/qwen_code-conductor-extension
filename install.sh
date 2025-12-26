#!/bin/bash

# Installation script for Conductor extension for Qwen Coder CLI

set -e  # Exit on any error

echo "Installing Conductor extension for Qwen Coder CLI..."

# Create the extensions directory if it doesn't exist
EXT_DIR="$HOME/.qwen/extensions/conductor"
mkdir -p "$EXT_DIR"

# Copy all extension files to the proper location
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp -r "$SCRIPT_DIR/commands" "$EXT_DIR/"
cp -r "$SCRIPT_DIR/templates" "$EXT_DIR/"
cp "$SCRIPT_DIR/qwen-extension.json" "$EXT_DIR/"
cp "$SCRIPT_DIR/QWEN.md" "$EXT_DIR/"
cp "$SCRIPT_DIR/LICENSE" "$EXT_DIR/"
cp "$SCRIPT_DIR/README.md" "$EXT_DIR/" 2>/dev/null || true  # Optional
cp "$SCRIPT_DIR/GEMINI.md" "$EXT_DIR/" 2>/dev/null || true  # Optional
cp "$SCRIPT_DIR/CONTRIBUTING.md" "$EXT_DIR/" 2>/dev/null || true  # Optional

echo "Conductor extension installed successfully!"
echo "You can now use the following commands in Qwen Coder CLI:"
echo "  /conductor:setup"
echo "  /conductor:newTrack"
echo "  /conductor:implement"
echo "  /conductor:status"
echo "  /conductor:revert"