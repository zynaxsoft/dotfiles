#!/usr/bin/env fish

echo "installing python(s)"
sudo apt install -y python3 python3-pip
curl -LsSf https://astral.sh/uv/install.sh | env UV_NO_MODIFY_PATH=1 sh

echo "Installing Rust"
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

echo "Installing Nodejs"
# installs fnm (Fast Node Manager)
mkdir -p ~/.local/bin
curl -fsSL https://fnm.vercel.app/install | bash -s -- --install-dir "$HOME/.local/share/fnm" --skip-shell
ln -sf ~/.local/share/fnm/fnm ~/.local/bin/
~/.local/bin/fnm env --use-on-cd --shell fish | source
# download and install Node.js
fnm use --install-if-missing 22
