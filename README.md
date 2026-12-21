# Spaceships One by Zifnap

A dark Omarchy theme with a bright orange accent, high-contrast text, and a collection of spacecraft and space-art wallpapers.

## Features

- Dark, high-contrast color palette with `#ff9f0a` orange accents
- Rounded window corners
- Eight high-resolution space and spacecraft wallpapers
- Optional automatic wallpaper rotation every 30 minutes

## Install

Clone or install this repository as an Omarchy theme:

```bash
omarchy theme install https://github.com/mheikkila64/spaceships-one-by-zifnap.git
omarchy theme set "Spaceships One by Zifnap"
```

For a manual installation, copy the repository directory to:

```text
~/.config/omarchy/themes/spaceships-one-by-zifnap
```

Then run:

```bash
omarchy theme set "Spaceships One by Zifnap"
```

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
