#!/usr/bin/env bash

# Start Solaar hidden in the tray at login, so it reapplies the device
# settings below whenever a device reconnects
echo -en "\nLinking Solaar autostart entry... "
autostart_dir="$HOME/.config/autostart"
mkdir -p "$autostart_dir"

if [ -L "$autostart_dir/solaar.desktop" ]; then
    echo "Already linked"
else
    [ -e "$autostart_dir/solaar.desktop" ] && mv "$autostart_dir/solaar.desktop" "$autostart_dir/solaar.desktop.bak"
    ln -s "$DOTFILES/solaar/solaar.desktop" "$autostart_dir/solaar.desktop"
    echo "linked"
fi

# F1-F12 send the function keys; hold Fn for brightness, media and the rest.
# Solaar stores this in ~/.config/solaar/config.yaml and reapplies it later,
# so it only needs the keyboard to be connected once.
echo -n "MX Mechanical F-key behaviour... "
if solaar config "MX Mechanical" fn-swap false &> /dev/null; then
    echo "F keys by default, Fn for media"
else
    echo "skipped (keyboard not connected)"
fi
