#!/bin/sh

if [ -f "$HOME/.Aptfile" ]; then
  echo "[apt] Installing dependencies"
  xargs -a "$HOME/.Aptfile" sudo apt install -y --no-install-recommends
fi

if [ -f "$HOME/.Aptfile.local" ]; then
  echo "[apt/local] Installing dependencies"
  xargs -a "$HOME/.Aptfile.local" sudo apt install -y --no-install-recommends
fi
