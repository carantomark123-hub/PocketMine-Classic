#!/data/data/com.termux/files/usr/bin/bash

set -e

REPO="carantomark123-hub/PocketMine-Classic"
SERVER_DIR="$HOME/PocketMine-Classic"
PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"

echo "================================"
echo "   POCKETMINE CLASSIC INSTALLER"
echo "================================"

pkg install curl -y
mkdir -p "$SERVER_DIR" "$PREFIX/bin"

echo "[1/3] Downloading ARM PHP..."
curl -fL "https://github.com/$REPO/releases/latest/download/php" -o "$SERVER_DIR/php"

echo "[2/3] Downloading PocketMine..."
curl -fL "https://github.com/$REPO/releases/latest/download/PocketMine-MP.phar" -o "$SERVER_DIR/PocketMine-MP.phar"

echo "[3/3] Installing launcher..."
curl -fL "https://raw.githubusercontent.com/$REPO/main/pmmp.sh" -o "$PREFIX/bin/pmmp"

chmod +x "$SERVER_DIR/php" "$PREFIX/bin/pmmp"

echo "Installation complete!"
echo "Start your server using: pmmp"
