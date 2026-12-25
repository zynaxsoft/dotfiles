#!/usr/bin/env fish

cd (dirname (status filename)); or exit 1

# Prerequisites
# fish_add_path ignores directories that don't exist yet
mkdir -p ~/.cargo/bin ~/.local/bin
fish_add_path -a ~/.cargo/bin ~/.local/bin
./steps/symlinks.fish

echo "Switching remote origin's URL of this git repo to ssh protocol"
git remote set-url origin 'git@github.com:zynaxsoft/dotfiles'

# echo "initialize and update git submodules"
# git submodule init
# git submodule update

./steps/github_cli.fish
./steps/languages.fish
./steps/tools.fish
./steps/tools_required_rust_installed.fish
./steps/nerd_fonts.fish
./steps/vim_neovim.fish
./steps/shell_and_terminals.fish
./steps/gpg.fish
./steps/wsl_stuff.fish
./update-scripts/zellij.fish
./steps/install_zellij_plugins.fish

# Must be the last one, its exit status is the result of the installation
./steps/verify.fish
