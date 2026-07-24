# csp-launcher

Toggle launcher for the Clip Studio Paint Windows VM on Terra.

Designed for **Bazzite** (atomic/immutable Linux). All files go to user-local directories (`~/.local/bin/`, `~/.local/share/applications/`). No root or system modifications required.

## Prerequisites

1. **SSH key-based auth** to `helios@terra` (no password prompt)
2. **Moonlight** installed via Flatpak: `flatpak install com.moonlight_stream.Moonlight`
3. **Tailscale** running on both machines

## Installation

```bash
git clone <repo-url> ~/csp-launcher
cd ~/csp-launcher
./install.sh
```

The launcher will appear in your app menu as "Clip Studio Paint".

## What It Does

- `csp-toggle` — bash script installed to `~/.local/bin/csp-toggle`
- `.desktop` file — generated dynamically during install (points to correct `$HOME`)

## Usage

- Click the icon to **start** the VM (if stopped)
- Click the icon again to **stop** the VM (if running)
- Moonlight launches automatically when the VM starts

## Troubleshooting

- If the launcher says "Cannot connect to Terra", check that Tailscale is running
- If Moonlight doesn't connect, wait a bit longer for Windows to fully boot
- Check Terra's Cockpit web UI at `https://terra.<tailnet>.ts.net` for VM status
- Run `ssh helios@terra` manually to verify SSH access works
