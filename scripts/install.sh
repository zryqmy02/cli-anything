#!/bin/bash
# Setup for CLI-Anything Skill
# 
# CLI-Anything is an AI coding agent plugin, not a standalone pip package.
# This script helps set up the environment for generating CLIs.

set -e

echo "=== CLI-Anything Skill Setup ==="
echo ""

# Check Python version
PYTHON_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
echo "Python version: $PYTHON_VERSION"

# Check pip
if ! python3 -m pip --version &>/dev/null; then
    echo "⚠️  pip not found. Installing..."
    curl -sS https://bootstrap.pypa.io/get-pip.py -o /tmp/get-pip.py
    python3 /tmp/get-pip.py --user --break-system-packages 2>/dev/null || {
        echo "❌ Failed to install pip. Please install it manually."
        exit 1
    }
fi

echo "✅ pip is available"

# Check Click (used for generated CLIs)
if ! python3 -c "import click" &>/dev/null; then
    echo "Installing Click (required for generated CLIs)..."
    python3 -m pip install click --break-system-packages --user 2>/dev/null
fi

echo "✅ Click is available"

# Clone CLI-Anything for reference
if [ ! -d "/tmp/CLI-Anything" ]; then
    echo "Cloning CLI-Anything for reference..."
    git clone https://github.com/HKUDS/CLI-Anything.git /tmp/CLI-Anything
fi

echo ""
echo "=== Setup Complete ==="
echo ""
echo "The CLI-Anything skill is ready to use."
echo "When you want to generate a CLI for a software:"
echo ""
echo "  1. Provide the software source code path or GitHub URL"
echo "  2. The AI agent will analyze the codebase"
echo "  3. Generate a complete CLI harness"
echo "  4. Install the CLI for use"
echo ""
echo "Example software sources:"
echo "  - https://github.com/GNOME/gimp"
echo "  - https://github.com/blender/blender"
echo "  - /path/to/local/software"