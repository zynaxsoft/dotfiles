#!/usr/bin/env fish

echo "installing nerd fonts"
sudo apt install -y fontconfig
mkdir -p ~/.local/share/fonts
cp ~/dotfiles/fonts/* ~/.local/share/fonts/
fc-cache -f
