#!/data/data/com.termux/files/usr/bin/bash
set -e

read -p "Are you sure you want to uninstall SearXNG completely? [y/N]: " CONFIRM
case "$CONFIRM" in
    [yY]|[yY][eE][sS]) ;;
    *) echo "[*] Canceled."; exit 0 ;;
esac

PIDS=$(pgrep -f "[p]ython searx/webapp.py" || true)
if [ -n "$PIDS" ]; then
    kill $PIDS 2>/dev/null || true
    sleep 2
    kill -9 $PIDS 2>/dev/null || true
fi

if command -v crontab >/dev/null 2>&1; then
    EXISTING_CRON=$(crontab -l 2>/dev/null || true)
    if [ -n "$EXISTING_CRON" ]; then
        echo "$EXISTING_CRON" | { grep -vE "update_searxng\.sh|update-searxng\.sh" || true; } | crontab -
    fi
fi

rm -rf "$HOME/searxng" "$HOME/searxng_venv"
rm -f "$HOME/searxng_settings.yml" "$HOME/searxng_settings_backup.yml" "$HOME/searxng.log" "$HOME/searxng-update.log"
rm -f "$HOME/install_dependencies_searxng.sh" "$HOME/setup_searxng.sh" "$HOME/start_searxng.sh" "$HOME/start-searxng.sh" "$HOME/stop_searxng.sh" "$HOME/update_searxng.sh"

termux-wake-unlock 2>/dev/null || true
echo "[✓] SearXNG completely uninstalled."
rm -f -- "$0"
