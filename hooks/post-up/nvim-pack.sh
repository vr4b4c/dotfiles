#!/usr/bin/env bash

echo "[nvim] Syncing vim.pack packages"
nvim --headless "+lua vim.pack.update(nil, { target = 'lockfile', force = true })" +qa
