# Spaceships One by Zifnap

A dark Omarchy theme with a bright orange accent, high-contrast text, and a collection of spacecraft and space-art wallpapers.

## Preview

![Spaceships One by Zifnap desktop preview](preview.png)

## Features

- Dark, high-contrast color palette with `#ff9f0a` orange accents
- Rounded window corners when installed as a local theme that includes `hyprland.lua`
- Eight high-resolution space and spacecraft wallpapers
- Optional automatic wallpaper rotation every 30 minutes

## Install a pinned snapshot

For a reproducible installation, use this reviewed commit:

```bash
git clone https://github.com/mheikkila64/spaceships-one-by-zifnap.git \
  "$HOME/.cache/spaceships-one-by-zifnap"
git -C "$HOME/.cache/spaceships-one-by-zifnap" checkout 317ceb2832bb525ccb2aee80f8302538f66c4602
mkdir -p "$HOME/.config/omarchy/themes/spaceships-one-by-zifnap"
git -C "$HOME/.cache/spaceships-one-by-zifnap" archive 317ceb2832bb525ccb2aee80f8302538f66c4602 \
  | tar -x -C "$HOME/.config/omarchy/themes/spaceships-one-by-zifnap"
omarchy theme set "Spaceships One by Zifnap"
```

The pinned snapshot does not contain a `.git` directory. Omarchy treats it as a local theme and loads its `hyprland.lua`; review that file before applying the theme because it is executable configuration.

Alternatively, `omarchy theme install https://github.com/mheikkila64/spaceships-one-by-zifnap.git` follows the repository's current default branch, so it is not commit-pinned. Omarchy intentionally excludes Lua files from Git-installed themes for safety; in that installation mode the theme-specific rounded-corner override is not applied.

## Wallpaper rights

The wallpaper images were selected from a local collection. Their original sources and redistribution licenses have not been independently verified. Do not assume the images are public domain or covered by a license for reuse; verify each image's rights with its original source before redistributing it. This repository does not grant additional rights to the images.

## Automatic wallpaper rotation

The optional systemd user timer rotates the theme wallpaper every 30 minutes.

Install and enable it:

```bash
./scripts/install-background-rotation.sh
```

Manage the timer:

```bash
spaceships-one-by-zifnap-bg-enable
spaceships-one-by-zifnap-bg-disable
spaceships-one-by-zifnap-bg-status
spaceships-one-by-zifnap-bg-next
```

The rotation script changes wallpapers only while `Spaceships One by Zifnap` is the active theme.

## Wallpapers

Wallpapers are stored in `backgrounds/` and rotate through Omarchy's theme background controls.
