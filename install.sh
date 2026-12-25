#!/bin/bash
# Sets up a fresh Ubuntu (WSL2) from nothing. Safe to run more than once.
set -eo pipefail

if [ "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)" != "$(realpath -m ~/dotfiles)" ]; then
    echo "This repo has to live in ~/dotfiles, the configs refer to that path." >&2
    exit 1
fi

# Ask for the password once and keep sudo alive until the end
sudo true
while sleep 60; do sudo -n true 2> /dev/null || exit; done &
trap 'kill $! 2> /dev/null' EXIT

echo "Adding custom ppa"
sudo apt update
sudo apt install -y software-properties-common
sudo add-apt-repository -y ppa:git-core/ppa
sudo add-apt-repository -y ppa:neovim-ppa/unstable
sudo apt update

echo "Installing prerequisites"
sudo apt install -y fish git curl wget cmake build-essential pkg-config libssl-dev openssl unzip

fish ~/dotfiles/install.fish
