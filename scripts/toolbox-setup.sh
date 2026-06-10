#!/usr/bin/env bash
set -euo pipefail

echo "=== Sefirah Development Setup for Fedora Silverblue / Toolbox ==="
echo ""
echo "This script sets up a toolbox container for Sefirah development."
echo "It will create a container named 'sefirah-dev' with .NET 9 SDK."
echo ""

CONTAINER_NAME="${1:-sefirah-dev}"

if ! command -v toolbox &>/dev/null; then
    echo "Error: toolbox is not installed."
    echo "On Silverblue, toolbox is pre-installed. Are you on a different OS?"
    exit 1
fi

if toolbox list | grep -q "$CONTAINER_NAME"; then
    echo "Container '$CONTAINER_NAME' already exists."
    echo "Enter it with: toolbox enter $CONTAINER_NAME"
    exit 0
fi

echo "Creating toolbox container '$CONTAINER_NAME'..."
toolbox create "$CONTAINER_NAME"

echo ""
echo "Installing .NET 9 SDK in the container..."
toolbox run --container "$CONTAINER_NAME" bash -c '
    sudo dnf install -y dotnet-sdk-9.0
'

echo ""
echo "=== Setup Complete ==="
echo ""
echo "Enter the container:   toolbox enter $CONTAINER_NAME"
echo ""
echo "Once inside, you can build the project:"
echo "  cd /path/to/Sefirah/src"
echo "  dotnet restore"
echo "  dotnet build -f net9.0-desktop"
echo "  dotnet run -f net9.0-desktop"
echo ""
echo "Or publish for Flatpak packaging:"
echo "  dotnet publish Sefirah/Sefirah.csproj -f net9.0-desktop -r linux-x64 -c Release --self-contained true"
echo ""
echo "To build the Flatpak (from the host, not inside toolbox):"
echo "  ./scripts/build-flatpak.sh"
