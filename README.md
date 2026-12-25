<img src="https://user-images.githubusercontent.com/1210722/66711562-2c5ccf00-edc9-11e9-947d-5c0f2e7add32.png" width=300><br>

# My dotfiles

My humble and messy dotfiles.

## Procedure

### Windows (WSL2)
In PowerShell. Reboot if it asks for it, then create the Linux user.
```powershell
wsl --set-default-version 2
wsl --install -d Ubuntu-26.04
```
Then install the [VictorMono Nerd Font](fonts) on the Windows side and select it in the terminal.
The fonts installed by the script are only visible from within Linux.

### Ubuntu
1. `git clone https://github.com/zynaxsoft/dotfiles ~/dotfiles` (it has to be there, the configs refer to this path)
2. `~/dotfiles/install.sh`
3. Open a new terminal

The script only asks for the sudo password, once. It ends with a list of what is missing, if any,
and it is safe to run again.

### What the script can't do
* `gh auth login`. Pick SSH and let it create and upload a key, this repo's remote is switched to ssh.
* `claude` to log in.
* Import the GPG key, then set `gpgsign = true` in `.gitconfig` to sign the commits.
* Things that belong to the machine go to `fish/configs/custom_host.fish` and `fish/configs/work.fish`.

## WSL2

* Add -ac option for vcxsrv (disable access control in the wizard)
* Edit resolv.conf to your prefered DNS. (1.1.1.1, 8.8.8.8, or your dns cache server)
* `runfullterminal` or `runterminal` command from **windows** terminal (or cmd/powershell). (since this utilize ipconfig.exe which won't be available in the pure Ubuntu environment.)
