#!/usr/bin/env bash
# Fails if vim reports any errors while loading ~/.vimrc
set -e

log=$(mktemp)

# -N: vim started with -u keeps 'compatible' on, which breaks line continuation
vim -N -es -u ~/.vimrc -i NONE -c "redir! > $log" -c 'silent messages' -c 'redir END' -c qa
cat "$log"
if grep -E 'E[0-9]+:' "$log"; then exit 1; fi
