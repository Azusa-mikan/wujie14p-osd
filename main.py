#!/usr/bin/env python3
import subprocess
import time
import signal
import logging
import os

MODE_MAP = {0x00: 'unleashed', 0x01: 'balanced', 0x02: 'quiet'}
RUNNING = True
ECPEEK = os.path.expanduser('~/.local/bin/ecpeek')

logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s ecd[%(process)d]: %(message)s',
    datefmt='%b %d %H:%M:%S',
)

def handle_signal(signum, frame):
    global RUNNING
    logging.info('shutting down')
    RUNNING = False

def read_raw():
    raw = subprocess.run(
        [ECPEEK, 'e4'],
        capture_output=True, text=True, check=True,
    ).stdout.strip()
    return int(raw)

def osd_gnome(name) -> int:
    r = subprocess.run([
        'gdbus', 'call', '--session',
        '--dest', 'org.gnome.Shell',
        '--object-path', '/org/gnome/Shell/Extensions/EcPower',
        '--method', 'org.gnome.Shell.Extensions.EcPower.ShowOsd',
        name,
    ], capture_output=True)
    return r.returncode

def osd_notify(name) -> int:
    r = subprocess.run([
        'notify-send', '-t', '1500', f'性能模式: {name}',
    ], capture_output=True)
    return r.returncode

osd_select = {
    'GNOME': osd_gnome
}

def osd_show(name):
    desktop = os.environ.get('XDG_CURRENT_DESKTOP', 'NOTIFY')
    osd_select.get(desktop, osd_notify)(name)

def main():
    signal.signal(signal.SIGTERM, handle_signal)
    signal.signal(signal.SIGINT, handle_signal)

    logging.info('started')
    last_val = None
    while RUNNING:
        try:
            val = read_raw()
            if val != last_val:
                last_val = val
                name = MODE_MAP.get(val, f'unknown(0x{val:02x})')
                logging.info(f'mode={name}')
                osd_show(name)
        except subprocess.CalledProcessError:
            pass
        except Exception as e:
            logging.error(f'{e}')
        time.sleep(0.5)

    logging.info('stopped')

if __name__ == '__main__':
    main()