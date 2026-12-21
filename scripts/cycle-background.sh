#!/usr/bin/bash

theme_name_file="$HOME/.local/state/omarchy/current/theme.name"
theme_name=$(cat "$theme_name_file" 2>/dev/null || true)

if [[ $theme_name == "spaceships-one-by-zifnap" ]]; then
  omarchy theme bg next
fi
