#!/usr/bin/env bash
set -e

PROJECT="wujie14p-osd"
BINDIR="${HOME}/.local/bin"
EXTDIR="${HOME}/.local/share/gnome-shell/extensions/ecosd@azusa-mikan"
SERVICEDIR="${HOME}/.config/systemd/user"
ECPEEK_SRC="ecpeek.c"
ECPEEK_BIN="${BINDIR}/ecpeek"
DAEMON_SRC="main.py"
DAEMON_BIN="${BINDIR}/ecosd"
SERVICE_SRC="ecosd.service"
SERVICE_TARGET="${SERVICEDIR}/ecosd.service"

echo "=== ${PROJECT} installer ==="

# ec_sys kernel module
echo "[1/6] Loading ec_sys kernel module..."
sudo modprobe ec_sys
echo "ec_sys" | sudo tee /etc/modules-load.d/ec_sys.conf

# --- ecpeek (C SUID helper) ---
echo "[2/6] Compiling ecpeek..."
if command -v gcc &>/dev/null; then
    gcc -O2 -o ecpeek "${ECPEEK_SRC}"
else
    echo "Error: gcc not found" >&2
    exit 1
fi

echo "[3/6] Installing ecpeek + capability..."
install -Dm 755 ecpeek "${ECPEEK_BIN}"
sudo setcap cap_dac_read_search+ep "${ECPEEK_BIN}"
getcap "${ECPEEK_BIN}"

# --- main.py ---
echo "[4/6] Installing ecosd..."
install -Dm 755 "${DAEMON_SRC}" "${DAEMON_BIN}"

# --- GNOME extension ---
if [[ "${XDG_CURRENT_DESKTOP}" =~ GNOME ]]; then
    echo "[5/6] Detected GNOME — installing extension..."
    if [[ -d "ext/ecosd@azusa-mikan" ]]; then
        mkdir -p "${EXTDIR}"
        cp -r ext/ecosd@azusa-mikan/* "${EXTDIR}/"
        echo "  Extension installed to ${EXTDIR}"
    fi
else
    echo "[5/6] Skipping GNOME extension (${XDG_CURRENT_DESKTOP})"
fi

# --- systemd user service ---
echo "[6/6] Installing systemd user service..."
mkdir -p "${SERVICEDIR}"
if [[ -f "${SERVICE_SRC}" ]]; then
    cp "${SERVICE_SRC}" "${SERVICE_TARGET}"
else
    cat > "${SERVICE_TARGET}" <<'SERVICEEOF'
[Unit]
Description=EC OSD MODE

[Service]
ExecStart=%h/.local/bin/ecosd
Restart=on-failure

[Install]
WantedBy=default.target
SERVICEEOF
fi
systemctl --user daemon-reload
systemctl --user enable --now ecosd

echo "=== Done ==="
echo ""
echo "To activate GNOME extension: log out and back in."
echo "  Or use: journalctl --user -u ecosd -f  to monitor"