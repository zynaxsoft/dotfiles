#!/usr/bin/env fish

function _link -d \
    "1st arg is the file in dotfiles, 2nd arg is the folder \
    it assumes you kindly put a slash at the end."
    set from ~/dotfiles/$argv[1]
    set target (basename $from)
    if test (count $argv) -lt 2
        set to $HOME/$target
    else
        set to ~/$argv[2]$target
    end
    mkdir -p (dirname $to)
    if test -e $to; and not test -L $to
        echo $to is not a symlink. Creating a back up.
        echo mv $to $to.bak
        mv $to $to.bak
    end
    echo ln -sfT $from $to
    ln -sfT $from $to
end


_link .vimrc
_link .tmux/.tmux.conf
_link .tmux/.tmux.conf.local
_link .gitconfig

_link starship.toml .config/
_link nvim .config/
_link fish/config.fish .config/fish/
_link fish/fish_plugins .config/fish/
_link fish/my_conf_d.fish .config/fish/conf.d/
_link zellij .config/
_link kitty .config/
_link ghostty .config/
_link opencode/opencode.json .config/opencode/
_link gitui .config/
_link bat .config/

_link claude/rules .claude/
_link claude/output-styles .claude/
_link claude/settings.json .claude/

_link gemini/commands .gemini/

# the name is different so _link can't be used
mkdir -p ~/.config/bacon
ln -sfT ~/dotfiles/bacon-prefs.toml ~/.config/bacon/prefs.toml

_link cargo/config.toml .cargo/

# gpg refuses to be quiet if others can read this
mkdir -p -m 700 ~/.gnupg
chmod 700 ~/.gnupg
_link .gnupg/gpg.conf .gnupg/

ln -sfT ~/dotfiles/bin/win32yank.exe ~/dotfiles/bin/win32yank

functions -e _link
