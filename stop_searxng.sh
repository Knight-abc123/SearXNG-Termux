#!/data/data/com.termux/files/usr/bin/bash
set -e

PIDS=$(pgrep -f "[p]ython searx/webapp.py" || true)
if [ -z "$PIDS" ]; then
    echo "[!] SearXNG is not currently running."
    exit 0
fi

echo "[*] Stopping SearXNG (PID: $PIDS)..."
kill $PIDS
for i in 1 2 3 4 5; do
    if ! pgrep -f "[p]ython searx/webapp.py" > /dev/null 2>&1; then
        echo "[✓] SearXNG stopped cleanly."
        exit 0
    fi
    sleep 1
done

REMAINING=$(pgrep -f "[p]ython searx/webapp.py" || true)
if [ -n "$REMAINING" ]; then
    kill -9 $REMAINING
fi
echo "[✓] SearXNG stopped."
