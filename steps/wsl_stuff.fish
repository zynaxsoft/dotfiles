#!/usr/bin/env fish

if uname -r | grep -qi microsoft
  # The one that comes with Ubuntu enables systemd and sets the default user.
  # Don't replace it.
  if not test -e /etc/wsl.conf
    echo "copying wsl.conf to /etc/"
    sudo cp $HOME/dotfiles/wsl.conf /etc/wsl.conf
  end

  echo "opening links in the Windows browser"
  # $BROWSER is set in fish/configs/env.fish
  mkdir -p ~/.local/bin
  ln -sf ~/dotfiles/bin/winbrowser ~/.local/bin/winbrowser
  ln -sf ~/dotfiles/bin/winbrowser ~/.local/bin/xdg-open
end
