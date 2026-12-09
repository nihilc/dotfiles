### Local send add firewall rule

If you have installed `ufw` execute the following rules

```sh
sudo ufw allow 53317/tcp
sudo ufw allow 53317/udp
```

and the restar the firewall

```
sudo ufw reload
```

### zsh compdump and history

I configure zsh to store history in `$XDG_STATE_HOME/zsh/history` but the directory don't exists by default so you need to create it, exact case for zcompdump in `$XDG_CACHE_HOME/zsh/zcompdump`

```bash
mkdir -p $XDG_STATE_HOME/zsh
mkdir -p $XDG_CACHE_HOME/zsh
```

### Enable ssh-agent start on session

Create `~/.config/systemd/user/ssh-agent.service`

Add the following content

```systemd
[Unit]
Description=SSH key agent

[Service]
Type=simple
Environment=SSH_AUTH_SOCK=%t/ssh-agent.socket
ExecStart=/usr/bin/ssh-agent -D -a $SSH_AUTH_SOCK

[Install]
WantedBy=default.target
```

Enable and Start the service

```sh
systemctl --user daemon-reload
systemctl --user enable --now ssh-agent.service
```

You need to tell your shell where to find the ssh-agent socket by setting the
`SSH_AUTH_SOCK` environment variable. Add the following line to your shell'
s configuration file (e.g., ~/.bashrc, ~/.zshrc, or ~/.profile)

```sh
export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR}/ssh-agent.socket"
```

### Disable integrad display

**this can give issues with hyprland after sleep if so then try the next section**

List the displays

```sh
ls /sys/class/drm
```

There are something like `card1-eDP-1` and `card1-HDMI-A-1` the `eDP-X` is the integrated

To disable the display in systemd-boot, edit `/boot/loader/entries/<entry-date>_linux.conf` and append in options `video=eDP-1:d`

### Disable integrated display in hyprland, gdm and sddm

- For hyprland just

  ```lua
  hl.monitor({ output = "eDP-1", disabled = true })
  ```

- For gdm first start gnome and configure the display to disable the integrated monitor, then copy the monitors.xml file `sh sudo cp ~/.config/monitors.xml /etc/xdg/monitors.xml`

- For sddm (X11) install `xorg-xrandr` and add to `/usr/share/sddm/scripts/Xsetup` the following line

  ```
  xrandr --output eDP-1 --off --output HDMI-A-1 --auto --primary
  ```

### Fix gtk3 theme for legacy apps

Install adwaita theme

```sh
sudo pacman -S adw-gtk-theme
```

Set `adw-gtk3-dark` on tweaks for legacy applications

Also install `nwg-look` and set theme there

To fix flatpaks

```sh
flatpak install flathub org.gtk.Gtk3theme.adw-gtk3-dark
flatpak override --user --env=GTK_THEME=adw-gtk3-dark
```

### Uniform look between gtk and qt (adwaita)

Install qt6ct and kvantum

```sh
yay -S qt6ct kvantum
```

Download [KvLibadwaita](https://github.com/GabePoel/KvLibadwaita)

Open qt6ct and select `kvantum-dark`

Open kvantum and select KvLibadwaitaDark

Set environment variables

```sh
QT_QPA_PLATFORMTHEME=qt6ct
QT_STYLE_OVERRIDE=kvantum
```

### GTK 4 remove close,minimize,maximize buttons

create `~/.config/gtk-4.0/settings.ini` and set

```
[Settings]
gtk-application-prefer-dark-theme=true
gtk-decoration-layout=:
```

### Zen-browser

remove border separation and radius, open `about:config` and set:

```
zen.theme.border-radius	= 0
zen.theme.content-element-separation = 0
```

if for some razon Zen is using a white theme because of gtk theming configuration just right click on side bar, edit theme, and click on the moon on top of the popup
