# Temporary Setup RDP Session
## 0. Enable debugging
set -x
PS4='+$(date +"%T.%3N"): '

## 1. Install xrdp (xorgxrdp comes with it) and let it read the TLS key and xsel and clear paste buffer
sudo apt update
sudo apt install --yes xrdp xsel
sudo adduser xrdp ssl-cert
echo 'xsel -bc && xsel -pc' >> ~/.bashrc

## 2. Make RDP sessions load the full Ubuntu GNOME desktop
cat > ~/.xsessionrc <<'EOF'
export GNOME_SHELL_SESSION_MODE=ubuntu
export XDG_CURRENT_DESKTOP=ubuntu:GNOME
export XDG_CONFIG_DIRS=/etc/xdg/xdg-ubuntu:/etc/xdg
EOF

## 3. Type-Text pastes with Ctrl-V, so make Terminal paste with Ctrl-V
gsettings set org.gnome.Terminal.Legacy.Keybindings:/org/gnome/terminal/legacy/keybindings/ paste '<Primary>v'

## 4. Optional: stop bash wrapping pasted text in bracketed-paste markers
echo "set enable-bracketed-paste off" >> ~/.inputrc

## 5. Start xrdp now and at every boot
sudo systemctl enable --now xrdp

## 6. Check
sudo ss -ltnp | grep 3389 # only xrdp should be listening
ip -4 addr # note Jump's address on the endpoint network
grep -E '^\s*AutomaticLoginEnable' /etc/gdm3/custom.conf 

## 7. Reboot (check if needed)
sudo reboot
