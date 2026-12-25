#!/usr/bin/env fish

# binstall downloads prebuilt binaries, and compiles only when there is none
echo "Installing cargo-binstall"
curl -L --proto '=https' --tlsv1.2 -sSf https://raw.githubusercontent.com/cargo-bins/cargo-binstall/main/install-from-binstall-release.sh | bash

echo "Installing rust tools"
# erdtree: beautiful tree
# tree-sitter-cli: nvim-treesitter needs it to build parsers
# stgit: stacked git
for tool in eza erdtree just zoxide tree-sitter-cli zellij stgit
    cargo binstall -y --locked $tool
end

mkdir -p ~/.config/fish/completions
type -q stg; and stg completion fish > ~/.config/fish/completions/stg.fish
