# nix-config

NixOS + Hyprland, flake-based, themed end-to-end from a single palette file.

![NixOS](https://img.shields.io/badge/NixOS-26.05-blue?logo=nixos&logoColor=white)
![Hyprland](https://img.shields.io/badge/WM-Hyprland-cyan)
![License](https://img.shields.io/badge/license-MIT-green)

## Stack

| Component       | Choice                                             |
|-----------------|----------------------------------------------------|
| OS              | NixOS 26.05 (flakes)                               |
| Compositor      | Hyprland                                           |
| Shell UI        | Quickshell: bar, popovers, notifications, OSD, lock screen |
| Launcher        | Rofi                                               |
| Terminal        | Kitty                                              |
| Shell           | Zsh + Oh-My-Zsh                                    |
| Editor          | Neovim (LSP, Treesitter, Telescope), VS Code       |
| Browser         | Firefox (themed via userChrome)                    |
| Lock / idle     | Quickshell lock + hypridle (Hyprlock fallback)     |
| File manager    | Thunar                                             |
| Audio           | PipeWire                                           |
| Graphics        | Intel iGPU drives the displays, NVIDIA PRIME offload |

## Theming

A palette is one file in `home/theme/palettes/`: colours, fonts, wallpaper and
the per-app integrations (GTK, VS Code, Neovim, Spicetify). Every themed surface
reads from it: Hyprland, Quickshell, Rofi, Kitty, Neovim, Firefox, GTK, Qt,
Hyprlock, Zathura, Spotify, VS Code and the wallpaper.

Palettes are discovered automatically and validated against
`home/theme/schema.nix`, so adding a theme means adding one file. Select it with
`theme` in `variables.nix`, or press `Alt+Shift+T` for a picker that edits
`variables.nix` and rebuilds.

![Tokyo Night](assets/theme-display/tokyo-night.png)

## Layout

```
flake.nix                    inputs; evaluates variables.nix and passes `vars` to every module
variables.nix                typed host settings: user, monitors, GPU bus IDs, default apps, theme
configuration.nix            NixOS entry point
modules/                     NixOS modules, one concern each
home/
├── home.nix                 Home Manager entry point
├── theme/                   palette resolver, schema, helpers, palettes/
├── programs/                one module per application
│   └── quickshell/          default.nix generates config/Theme.qml and config/Programs.qml
│       └── shell/           config/ services/ widgets/ bar/ panes/ overlays/ lock/
├── scripts/  scripts.nix    shell scripts wrapped with their runtime dependencies
├── templates.nix            Thunar "Create Document" templates
└── xdg.nix                  user dirs, default applications
assets/                      wallpapers, screenshots, lock-screen GIF (gifs/)
```

Modules receive `vars` (host settings) and, on the Home Manager side, `theme`
as module arguments.

## Quickshell

The shell is layered so state lives in one place:

| Directory   | Role                                                         |
|-------------|--------------------------------------------------------------|
| `config/`   | Design tokens (`Style`), glyphs (`Icons`), generated `Theme` and `Programs` |
| `services/` | Singletons wrapping system state: audio, media, network, Bluetooth, power, stats, notifications, brightness, visualizer |
| `widgets/`  | Reusable controls: pills, popovers, sliders, toggles, cards  |
| `bar/`      | One module per bar pill                                      |
| `panes/`    | Popover contents shown on hover                              |
| `overlays/` | Notification toasts and the volume/brightness OSD           |
| `lock/`     | Session lock: password field, media, status, session actions |

## Dev environments

Nothing project-specific is installed globally. Each project carries its own
`flake.nix` devShell and an `.envrc` (`use flake`); direnv loads it on `cd`, and
the VS Code direnv extension picks up the same environment.

VS Code's .NET extensions are the exception, because they are part of the
editor: they run on `dotnet-aspnetcore_10` from `vscode.nix`. Roslyn needs
`Microsoft.NETCore.App` and C# Dev Kit needs `Microsoft.AspNetCore.App`. If
either is missing, the extensions try to download a .NET host, which cannot run
on NixOS.

In a non-git working tree, Nix copies the entire directory into the store on
every evaluation. For a Unity project under Plastic SCM that includes the 20+ GB
`Library/` cache, so put the flake in a `nix/` subdirectory and use
`use flake ./nix`.

## Keybinds (mod = Alt)

| Key                       | Action                        |
|---------------------------|-------------------------------|
| `mod + Return`            | Terminal                      |
| `mod + Q`                 | Close window                  |
| `mod + B / D / V / S`     | Firefox / Discord / VS Code / Spotify |
| `mod + F`                 | File manager                  |
| `mod + \`                 | App launcher                  |
| `mod + C`                 | Clipboard history             |
| `mod + L`                 | Lock screen                   |
| `mod + W`                 | Fullscreen                    |
| `mod + Space`             | Toggle floating               |
| `mod + T`                 | Toggle split direction        |
| `mod + E` / `Shift + E`   | Move to / toggle scratchpad   |
| `mod + Shift + S`         | Screenshot (area)             |
| `mod + Shift + T`         | Theme switcher                |
| `mod + 1-0`               | Switch workspace              |
| `mod + Shift + 1-0`       | Move window to workspace      |
| `mod + Arrows`            | Move focus                    |
| `mod + Ctrl + ←/→`        | Move workspace to monitor     |
| `Win + Space`             | Cycle keyboard layout (us/il) |

Bar: hover any pill for its popover. Clock: right-click toggles Do Not Disturb,
middle-click clears notifications. Volume: scroll to adjust, click to mute,
right-click for the mixer.

## Monitors

Set in `variables.nix → hardware.monitors`:

```
┌──────────┐ ┌──────────┐ ┌──────────┐
│   left   │ │  center  │ │  laptop  │
│   DP-4   │ │   DP-3   │ │  eDP-1   │
│ 1080@165 │ │ 1080@165 │ │          │
└──────────┘ └──────────┘ └──────────┘
```

Run `hyprctl monitors` to find output names.

## Build

```sh
git clone https://github.com/B3n00n/nix-config.git /etc/nixos
sudo nixos-rebuild switch --flake /etc/nixos
```
