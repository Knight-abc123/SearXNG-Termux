#!/data/data/com.termux/files/usr/bin/bash
set -e

SEARXNG_DIR="$HOME/searxng"
VENV_DIR="$HOME/searxng_venv"
SETTINGS_FILE="$HOME/searxng_settings.yml"
LOG_FILE="$HOME/searxng.log"

if [ ! -f "$SEARXNG_DIR/searx/webapp.py" ] || [ ! -f "$VENV_DIR/bin/activate" ]; then
    echo "[!] SearXNG is not set up properly. Run ./setup_searxng.sh first."
    exit 1
fi

EXISTING_PID=$(pgrep -f "[p]ython searx/webapp.py" || true)
if [ -n "$EXISTING_PID" ]; then
    echo "[!] SearXNG is already running (PID: $EXISTING_PID). Run ./stop_searxng.sh to stop it."
    exit 0
fi

termux-wake-lock 2>/dev/null || true
cd "$SEARXNG_DIR"
source "$VENV_DIR/bin/activate"

if [ -f "$SETTINGS_FILE" ]; then
    export SEARXNG_SETTINGS_PATH="$SETTINGS_FILE"
fi

if [ "$1" = "-b" ] || [ "$1" = "--background" ]; then
    echo "[*] Starting SearXNG in the background..."
    nohup python searx/webapp.py > "$LOG_FILE" 2>&1 &
    sleep 1
    NEW_PID=$(pgrep -f "[p]ython searx/webapp.py" || true)
    echo "[✓] Running in background (PID: $NEW_PID). Logs: tail -f $LOG_FILE"
else
    echo "[*] Starting SearXNG on http://0.0.0.0:8888 (Ctrl+C to stop)..."
    python searx/webapp.py
fi
