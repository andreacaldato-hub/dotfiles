#!/usr/bin/env bash
# Carica eventuali gestori di versioni Node (es. nvm o fnm)
export PATH="$HOME/.nvm/versions/node/$(ls -1 $HOME/.nvm/versions/node 2>/dev/null | tail -n 1)/bin:$HOME/.local/share/fnm:$PATH"

cd "$HOME/others/webeep-sync/" || exit 1
yarn start
