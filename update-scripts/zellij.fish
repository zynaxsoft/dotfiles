#!/usr/bin/env fish
# Install zellij first
if not type -q zellij
    echo "Install zellij first"
    exit 1
end
mkdir -p ~/.local/share/fish/generated_completions
zellij setup --generate-completion fish > ~/.local/share/fish/generated_completions/zellij.fish
