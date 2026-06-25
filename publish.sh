#!/usr/bin/env bash
# Morgen-O-Mat -> GitHub push (Repo: WhileTrueBlackObelizk/Morgen-O-Mat)
set -e
cd "$(dirname "${BASH_SOURCE[0]}")"

echo "=== Morgen-O-Mat -> GitHub push ==="
git remote remove origin 2>/dev/null || true
git remote add origin https://github.com/WhileTrueBlackObelizk/Morgen-O-Mat.git
git branch -M main
git push -u origin main
echo "Online: https://github.com/WhileTrueBlackObelizk/Morgen-O-Mat"
