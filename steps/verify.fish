#!/usr/bin/env fish
# Each step carries on after a failure, so look at what is really there.

set -l missing

for cmd in fish git gh nvim vim tmux zellij starship \
        cargo cargo-binstall uv fnm \
        bat fd rg fzf jq delta eza erd just zoxide tree-sitter stg \
        ranger gpg claude
    type -q $cmd; or set -a missing "command: $cmd"
end

# fnm puts node in PATH only in interactive shells
fnm exec --using=default node --version > /dev/null 2>&1; or set -a missing "command: node"

for link in ~/.gitconfig ~/.tmux.conf ~/.config/{nvim,zellij,bat,starship.toml} \
        ~/.config/fish/{config.fish,conf.d/my_conf_d.fish} \
        ~/.config/opencode/opencode.json ~/.config/bacon/prefs.toml \
        ~/.claude/settings.json
    # -L for being a link, -e for the link not being dead
    test -L $link -a -e $link; or set -a missing "link: $link"
end

for file in ~/.local/share/nvim/site/parser/markdown{,_inline}.so \
        ~/.local/share/zellij/zjstatus.wasm \
        ~/.config/fish/themes/catppuccin-macchiato.theme \
        ~/.config/fish/functions/_fzf_search_directory.fish
    test -s $file; or set -a missing "file: $file"
end

string match -q '*/fish' (getent passwd (id -un)); or set -a missing "login shell is not fish"

if set -q missing[1]
    echo
    echo "Some parts did not get installed. Scroll up for the reason, then run ./install.sh again:"
    printf '  %s\n' $missing
    exit 1
end

echo
echo "All good. Open a new terminal to get into fish."
