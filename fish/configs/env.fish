set -gx COLORTERM truecolor
set -gx GPG_TTY $(tty)
set -gx EDITOR (which nvim)
set -gx fish_cursor_insert block
if set -q WSL_DISTRO_NAME
    set -gx BROWSER ~/.local/bin/winbrowser
end

# FZF Catppuccin-Macchiato theme
set -Ux FZF_DEFAULT_OPTS "\
--color=bg+:#363a4f,bg:#24273a,spinner:#f4dbd6,hl:#ed8796 \
--color=fg:#cad3f5,header:#ed8796,info:#c6a0f6,pointer:#f4dbd6 \
--color=marker:#f4dbd6,fg+:#cad3f5,prompt:#c6a0f6,hl+:#ed8796"
set -Ux fzf_fd_opts --hidden --exclude=.git
