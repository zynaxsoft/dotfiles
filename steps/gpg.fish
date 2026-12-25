#!/usr/bin/env fish

echo "install and config gpg-agent"
sudo apt install -y gnupg2 gnupg-agent
sudo apt install -y pinentry-tty
mkdir -p -m 700 $HOME/.gnupg
if test -e $HOME/.gnupg/gpg-agent.conf
    mv $HOME/.gnupg/{gpg-agent.conf,gpg-agent.conf.bak}
end
cp $HOME/dotfiles/.gnupg/gpg-agent.conf $HOME/.gnupg/gpg-agent.conf
gpg-connect-agent reloadagent /bye
