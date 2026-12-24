#!/usr/bin/env zsh

set -euo pipefail

BREWFILE="$(dirname "$0")/../packages/Brewfile"

brew update
brew bundle --file="$BREWFILE" --force-cleanup
