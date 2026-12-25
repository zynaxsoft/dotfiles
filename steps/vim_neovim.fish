#!/usr/bin/env fish

echo "install vim & neovim"
sudo apt install -y neovim vim-gtk3

echo "Installing nvim plugins"
# 2 times just to be sure
nvim --headless "+Lazy! sync" +qa
nvim --headless "+Lazy! sync" +qa

echo "Installing treesitter parsers"
# nvim's own markdown ftplugin errors out without these two.
# Add more here, or use :TSInstall
nvim --headless -c 'lua require("nvim-treesitter").install({ "markdown", "markdown_inline" }):wait(300000)' +qa
