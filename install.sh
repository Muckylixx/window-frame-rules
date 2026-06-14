#!/usr/bin/env bash

UUID="window-frame-rules@muckylixx"
HERE="$(cd "$(dirname "$0")" && pwd)"
TARGET="$HOME/.local/share/cinnamon/extensions/$UUID"
CONFIG_DIR="$HOME/.config/window-frame-rules"
BIN_DIR="$HOME/.local/bin"
TS="$(date +%Y%m%d_%H%M%S)"

mkdir -p "$HOME/.local/share/cinnamon/extensions" "$CONFIG_DIR" "$BIN_DIR"

if [ -d "$TARGET" ]; then
    mv "$TARGET" "${TARGET}.BAK.${TS}"
    echo "Previous installation backed up to ${TARGET}.BAK.${TS}"
fi

cp -a "$HERE/extension/$UUID" "$TARGET"

if [ ! -f "$CONFIG_DIR/config.json" ]; then
    cp "$HERE/default-config.json" "$CONFIG_DIR/config.json"
fi

cp "$HERE/configurator.py" "$CONFIG_DIR/configurator.py"
cp "$HERE/default-config.json" "$CONFIG_DIR/default-config.json"
chmod +x "$CONFIG_DIR/configurator.py"

cat > "$BIN_DIR/window-frame-rules-config" <<EOF
#!/usr/bin/env bash
exec python3 "$CONFIG_DIR/configurator.py" "\$@"
EOF
chmod +x "$BIN_DIR/window-frame-rules-config"

echo
echo "Window Frame Rules installed."
echo "Configuration: window-frame-rules-config"
echo "Enable it in Cinnamon Settings -> Extensions."
echo "On X11 you can reload Cinnamon with Alt+F2, then r, then Enter."
