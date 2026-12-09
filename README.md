# Rei Larp
There's no end in Larping.

## :3

- i3: Tiling window manager
- Alacritty: Terminal
- Rofi: Application launcher
- Dunst: Notification deamon
- Btop: Resource monitor
- Picom: Compositor with GLX as backend

### Look and Feel

- **GTK theme:** `rose-pine-dawn-gtk`
- **Icons:** Papirus-Dark with Catppuccin Mocha Lavender folders (`papirus-folders-catppuccin-git`)
- **Cursor:** Hatsune Miku cursors
- **Fonts:** JetBrains Mono Nerd Font, Font Awesome

## Troubleshooting

### xrandr
You might have to set your display configuration manually. If your screen is not ok then change stuffs in this file `~/.config/i3/modules/autostart.conf`, follow these steps:

1. Find your correct display outputs by running:
   ```bash
   xrandr
   ```

2. Update the configuration line with your active display name, resolution, and refresh rate:
   ```bash
   exec --no-startup-id xrandr --output <YOUR_DISPLAY> --mode <YOUR_RES> --rate <YOUR_HZ> --primary
   ```

### rofi
If the interface layout is bad it's due to the hardcoded `padding: 800px;` line in `~/.config/rofi/theme.rasi`. 

To fix the oversized window layout, replace the window block parameters with these stuff

```bash
window {
    background-color: transparent;
    border:           2px;
    border-color:     @crust;
    width:            550px;
    padding:          20px;
}
```

### GTK Theme
Open `lxappearance` and select:
   - **Widget:** rose-pine-dawn-gtk
   - **Icon theme:** Papirus-Dark
   - **Cursor:** Miku cursor

## Screenshots
