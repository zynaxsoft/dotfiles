#!/usr/bin/env fish

echo "installing tmux"
sudo apt install -y tmux

echo "installing fish plugins"
# fish is already installed at the beginning
# `fisher update` installs everything in fish_plugins, including fisher itself
curl -sL https://git.io/fisher | source && fisher update
yes | fish_config theme save catppuccin-macchiato

echo "install starship prompt"
curl -fsSL https://starship.rs/install.sh | sudo sh -s -- -y

echo "making fish the login shell"
sudo chsh -s (command -s fish) (id -un)
