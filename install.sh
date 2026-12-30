#!/bin/sh
# Installs the Illini Companion helper from Terminal in one line:
#   curl -fsSL https://raw.githubusercontent.com/jweivy/illini-companion-helper/main/install.sh | sh
# It downloads the same helper as the .dmg on the releases page, sets it up for
# your browsers and Claude Desktop, and deletes the download. Files fetched by
# curl are not held back by macOS, so there is no "Open Anyway" step.
# This file is published as install.sh at the top of github.com/jweivy/illini-companion-helper.
# To remove the helper later: "$HOME/Library/Application Support/Illini Companion/illini-helper" uninstall
set -e

# Everything runs from one function called on the last line, so a download cut short runs nothing.
main() {
  if [ "$(uname -s)" != "Darwin" ] || [ "$(uname -m)" != "arm64" ]; then
    echo "The Illini Companion helper is built for Macs with Apple silicon (M1 or newer) only." >&2
    exit 1
  fi
  folder="$(mktemp -d)"
  trap 'rm -rf "$folder"' EXIT
  echo "Downloading the Illini Companion helper..."
  curl -fsSL -o "$folder/helper.zip" "https://github.com/jweivy/illini-companion-helper/releases/latest/download/illini-companion-helper.zip"
  unzip -q "$folder/helper.zip" -d "$folder"
  sh "$folder/Illini Companion Helper/install.sh" --claude-desktop
}

main
