#!/usr/bin/bash

set -euo pipefail

theme_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
install_dir="$HOME/.local/lib/spaceships-one-by-zifnap"
unit_dir="$HOME/.config/systemd/user"
bin_dir="$HOME/.local/bin"

mkdir -p "$install_dir" "$unit_dir" "$bin_dir"
install -m 0755 "$theme_dir/scripts/cycle-background.sh" "$install_dir/cycle-background.sh"

cat >"$unit_dir/spaceships-one-by-zifnap-background.service" <<'EOF'
[Unit]
Description=Cycle the Spaceships One by Zifnap theme background

[Service]
Type=oneshot
ExecStart=/usr/bin/bash %h/.local/lib/spaceships-one-by-zifnap/cycle-background.sh
EOF

cat >"$unit_dir/spaceships-one-by-zifnap-background.timer" <<'EOF'
[Unit]
Description=Cycle Spaceships One by Zifnap every 30 minutes

[Timer]
OnBootSec=30min
OnUnitActiveSec=30min
Persistent=true

[Install]
WantedBy=timers.target
EOF

systemctl --user daemon-reload
systemctl --user enable --now spaceships-one-by-zifnap-background.timer

ln -sfn "$install_dir/cycle-background.sh" "$bin_dir/spaceships-one-by-zifnap-bg-next"

cat >"$bin_dir/spaceships-one-by-zifnap-bg-enable" <<'EOF'
#!/usr/bin/bash
systemctl --user enable --now spaceships-one-by-zifnap-background.timer
EOF

cat >"$bin_dir/spaceships-one-by-zifnap-bg-disable" <<'EOF'
#!/usr/bin/bash
systemctl --user disable --now spaceships-one-by-zifnap-background.timer
EOF

cat >"$bin_dir/spaceships-one-by-zifnap-bg-status" <<'EOF'
#!/usr/bin/bash
systemctl --user status spaceships-one-by-zifnap-background.timer --no-pager
EOF

chmod 0755 \
  "$bin_dir/spaceships-one-by-zifnap-bg-enable" \
  "$bin_dir/spaceships-one-by-zifnap-bg-disable" \
  "$bin_dir/spaceships-one-by-zifnap-bg-status"
