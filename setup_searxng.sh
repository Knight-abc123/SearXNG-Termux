#!/data/data/com.termux/files/usr/bin/bash
set -e

SEARXNG_DIR="$HOME/searxng"
VENV_DIR="$HOME/searxng_venv"
SETTINGS_FILE="$HOME/searxng_settings.yml"

for cmd in git python clang openssl; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "[!] Missing '$cmd'. Please run ./install_dependencies_searxng.sh first."
        exit 1
    fi
done

echo "=== [1/4] Cloning SearXNG repository ==="
if [ -d "$SEARXNG_DIR" ] && [ ! -f "$SEARXNG_DIR/requirements.txt" ]; then
    echo "[!] Found broken/incomplete SearXNG folder. Cleaning up..."
    rm -rf "$SEARXNG_DIR"
fi

if [ ! -d "$SEARXNG_DIR" ]; then
    git clone https://github.com/searxng/searxng.git "$SEARXNG_DIR"
else
    echo "[*] Valid SearXNG repository found at $SEARXNG_DIR."
fi
cd "$SEARXNG_DIR"

echo "=== [2/4] Setting up Python virtual environment ==="
if [ -d "$VENV_DIR" ] && [ ! -f "$VENV_DIR/bin/activate" ]; then
    echo "[!] Found incomplete venv. Recreating..."
    rm -rf "$VENV_DIR"
fi

if [ ! -f "$VENV_DIR/bin/activate" ]; then
    python -m venv "$VENV_DIR"
fi
source "$VENV_DIR/bin/activate"

pip install --upgrade pip setuptools wheel setuptools-scm hatchling pyyaml --quiet

echo "=== [3/4] Installing Python dependencies ==="
MSGSPEC_REQ=$(grep -i '^msgspec' requirements.txt || echo "msgspec")
pip install --no-build-isolation "$MSGSPEC_REQ" --quiet
pip install --extra-index-url https://termux-user-repository.github.io/pypi/ --no-build-isolation -r requirements.txt --quiet
pip install --no-build-isolation -e . --quiet

echo "=== [4/4] Configuring external settings.yml ==="
if [ ! -f "$SETTINGS_FILE" ]; then
    cp searx/settings.yml "$SETTINGS_FILE"
    SECRET_KEY=$(openssl rand -hex 32)
    sed -i "s/secret_key:.*/secret_key: \"$SECRET_KEY\"/" "$SETTINGS_FILE"
    sed -i 's/bind_address:.*/bind_address: "0.0.0.0"/' "$SETTINGS_FILE"
    sed -i 's/port:.*/port: 8888/' "$SETTINGS_FILE"
    sed -i 's/base_url:.*/base_url: false/' "$SETTINGS_FILE"
    sed -i 's/limiter:.*/limiter: false/' "$SETTINGS_FILE"
else
    echo "[*] Keeping existing settings at $SETTINGS_FILE"
fi

git checkout --quiet -- .
git clean -fd --quiet

echo ""
echo "=========================================================="
echo " [✓] SearXNG setup complete!"
echo " Run ./start_searxng.sh to start the server."
echo "=========================================================="
