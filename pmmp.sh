
#!/data/data/com.termux/files/usr/bin/bash

SERVER_DIR="$HOME/PocketMine-Classic"
PHP="$SERVER_DIR/php"
PHAR="$SERVER_DIR/PocketMine-MP.phar"

if [ ! -x "$PHP" ]; then
    echo "[ERROR] PHP executable not found!"
    exit 1
fi

if [ ! -f "$PHAR" ]; then
    echo "[ERROR] PocketMine-MP.phar not found!"
    exit 1
fi

cd "$SERVER_DIR" || exit 1

echo "======================================"
echo "       POCKETMINE CLASSIC"
echo "======================================"
echo "Starting PocketMine-MP..."

exec "$PHP" "$PHAR" --enable-ansi --no-wizard "$@"
