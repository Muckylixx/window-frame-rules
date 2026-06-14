#!/usr/bin/env bash
UUID="window-frame-rules@muckylixx"
rm -rf "$HOME/.local/share/cinnamon/extensions/$UUID"
rm -f "$HOME/.local/bin/window-frame-rules-config"
echo "Extension removed. User configuration remains in ~/.config/window-frame-rules/."
