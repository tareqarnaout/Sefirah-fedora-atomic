#!/usr/bin/env bash
set -euo pipefail

APP_ID="com.castle.sefirah"
BUILD_DIR="$(dirname "$0")/../.flatpak-builder/build-dir"
REPO_DIR="$(dirname "$0")/../.flatpak-builder/repo"
MANIFEST="$(dirname "$0")/../dist/com.castle.sefirah.yaml"

echo "=== Sefirah Flatpak Builder ==="

if ! command -v flatpak-builder &>/dev/null; then
    echo "Error: flatpak-builder is not installed."
    echo "Install it with: flatpak install org.flatpak.Builder"
    exit 1
fi

echo "Installing required runtimes/SDKs (if not already present)..."
sudo flatpak install --noninteractive flathub \
    org.freedesktop.Platform//24.08 \
    org.freedesktop.Sdk//24.08 \
    org.freedesktop.Sdk.Extension.dotnet9//24.08 2>/dev/null || true

echo "Building $APP_ID..."
flatpak-builder \
    --force-clean \
    --system \
    --install-deps-from=flathub \
    --repo="$REPO_DIR" \
    "$BUILD_DIR" \
    "$MANIFEST"

echo ""
echo "Build complete. Choose an option:"
echo "  1. Install locally:  flatpak-builder --system --install --force-clean $BUILD_DIR $MANIFEST"
echo "  2. Create bundle:    flatpak build-bundle $REPO_DIR $APP_ID.flatpak $APP_ID"
echo "  3. Run now:          flatpak-builder --run $BUILD_DIR $MANIFEST Sefirah"
echo ""
echo "To install: flatpak-builder --system --install --force-clean $BUILD_DIR $MANIFEST"
