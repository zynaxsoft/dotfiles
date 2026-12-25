#!/usr/bin/env fish

echo "Installing Tools"
# git-delta is the pager in .gitconfig, jq is for claude/statusline.sh
sudo apt install -y -o Dpkg::Options::="--force-overwrite" bat ripgrep fd-find jq git-delta
mkdir -p ~/.local/bin
# Ubuntu renames these two
ln -sf /usr/bin/fdfind ~/.local/bin/fd
ln -sf /usr/bin/batcat ~/.local/bin/bat
# makes bat and delta see the theme in bat/themes
~/.local/bin/bat cache --build

# FZF
if not test -d ~/.local/fzf
    git clone --depth 1 https://github.com/junegunn/fzf.git ~/.local/fzf
end
~/.local/fzf/install --all
ln -sf $HOME/.local/fzf/bin/fzf $HOME/.local/bin/fzf

sudo apt install -y ranger gnome-tweaks xsel xclip

echo "Installing Claude Code"
curl -fsSL https://claude.ai/install.sh | bash
