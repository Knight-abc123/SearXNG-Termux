#!/data/data/com.termux/files/usr/bin/bash
set -e

SEARXNG_DIR="$HOME/searxng"
VENV_DIR="$HOME/searxng_venv"
SETTINGS_FILE="$HOME/searxng_settings.yml"
LOG_FILE="$HOME/searxng.log"

if [ ! -f "$SEARXNG_DIR/requirements.txt" ] || [ ! -f "$VENV_DIR/bin/activate" ]; then
    echo "[!] SearXNG is not set up properly. Run ./setup_searxng.sh first."
    exit 1
fi

cd "$SEARXNG_DIR"
echo "[*] Checking for upstream updates..."
git fetch origin master --quiet

LOCAL=$(git rev-parse HEAD)
REMOTE=$(git rev-parse origin/master)

if [ "$LOCAL" = "$REMOTE" ]; then
    echo "[✓] SearXNG is already up to date (${LOCAL:0:7})."
    exit 0
fi

echo "[*] Update found! (${LOCAL:0:7} -> ${REMOTE:0:7})"
git checkout --quiet -- .
git clean -fd --quiet
git pull origin master --quiet

source "$VENV_DIR/bin/activate"
pip install --upgrade pip setuptools wheel setuptools-scm hatchling pyyaml --quiet

MSGSPEC_REQ=$(grep -i '^msgspec' requirements.txt || echo "msgspec")
pip install --no-build-isolation "$MSGSPEC_REQ" --quiet
pip install --extra-index-url https://termux-user-repository.github.io/pypi/ --no-build-isolation -r requirements.txt --quiet
pip install --no-build-isolation -e . --quiet

PID=$(pgrep -f "[p]ython searx/webapp.py" || true)
if [ -n "$PID" ]; then
    echo "[*] Restarting running SearXNG instance (PID: $PID)..."
    kill "$PID"
    sleep 2
    export SEARXNG_SETTINGS_PATH="$SETTINGS_FILE"
    nohup python searx/webapp.py > "$LOG_FILE" 2>&1 &
    echo "[✓] SearXNG updated and restarted in the background!"
else
    echo "[✓] SearXNG updated! Run ./start_searxng.sh to start it."
fi
