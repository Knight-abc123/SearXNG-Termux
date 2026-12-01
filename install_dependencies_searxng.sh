#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "=== Installing Termux system dependencies for SearXNG ==="
pkg update -y
pkg install -y git python python-pip clang make binutils pkg-config libffi openssl openssl-tool libxml2 libxslt rust procps

echo "[✓] System dependencies installed! You can now run ./setup_searxng.sh"
