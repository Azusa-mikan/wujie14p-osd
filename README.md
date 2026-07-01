# wujie14p-osd

MECHREVO WUJIE14 PRO (7840HS) EC OSD for Linux.

## Features

- Read EC register 0xe4 for hardware performance mode
- Shows GNOME native OSD on Fn+F1 press
- Follows EC behavior on AC plug/unplug automatically

## Dependencies

- `ec_sys` — kernel module, exposes EC register space
- `ecpeek` — SUID capability helper for reading EC registers (compiled during install)
- GNOME Shell extension (if using GNOME) — native OSD window
- `notify-send` — fallback notification

## Installation

```bash
git clone https://github.com/Azusa-mikan/wujie14p-osd.git
cd wujie14p-osd
bash ./install.sh
```

## Usage

The daemon runs automatically after installation.
Press Fn+F1 to switch performance modes.

GNOME users: log out and back in if OSD does not appear, then enable the extension.

## Hardware Compatibility

Tested on:

| Item   | Value                  |
|--------|------------------------|
| Model  | MECHREVO WUJIE14 PRO   |
| CPU    | AMD Ryzen 7 7840HS     |
| BIOS   | INSYDE T140\_PHX\_V20  |
| Kernel | 7.0.14-arch1-1         |
| DE     | GNOME 50 (Wayland)     |

## TODO

- [ ] Additional EC features (fan speed, temperature, charging status)