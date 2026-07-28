# Sway Everforest Rice

Everforest Dark Medium themed Sway desktop config.

![Preview](https://via.placeholder.com/800x400?text=Screenshot)

## Components

| Component   | Role                          |
|-------------|-------------------------------|
| **Sway**    | Wayland compositor (tiling)   |
| **Waybar**  | Top status bar                |
| **Rofi**    | App launcher (centered)       |
| **Alacritty** | Terminal emulator           |
| **Starship** | Shell prompt                 |
| **wlogout** | Power menu (lock/logout/etc)  |
| **swaylock** | Lock screen with clock       |
| **swayidle** | Auto-lock & DPMS management  |

## Install

```bash
cd ~/my-dotfiles && ./install.sh
```

Or on a fresh machine:

```bash
git clone https://github.com/nullsec/my-dotfiles ~/my-dotfiles && cd ~/my-dotfiles && ./install.sh
```

Reload Sway with `$mod+Shift+C` after install.

## Keybinds

| Key | Action |
|-----|--------|
| `$mod+Return` | Terminal |
| `$mod+Space` | App launcher |
| `$mod+Q` | Kill window |
| `$mod+F` | Fullscreen |
| `$mod+T` | Toggle float |
| `$mod+1-0` | Switch workspace |
| `$mod+Tab` | Power menu |
| `$mod+L` | Lock screen |
| `Print` | Area screenshot |
| `Shift+Print` | Full screenshot |

## Colors

| Role | Hex |
|------|-----|
| Background | `#2d353b` |
| Foreground | `#d3c6aa` |
| Accent | `#a7c080` |
| Border | `#475258` |
| Red | `#e67e80` |
| Yellow | `#dbbc7f` |
| Blue | `#7fbbb3` |
| Magenta | `#d699b6` |
| Cyan | `#83c092` |
