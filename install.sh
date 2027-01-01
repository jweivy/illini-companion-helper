#!/bin/sh
# Installs the Illini Companion helper from Terminal in one line:
#   curl -fsSL https://raw.githubusercontent.com/jweivy/illini-companion-helper/main/install.sh | sh
# It downloads one fixed release of the helper, checks the download against the
# fingerprint written below, sets it up for your browsers and Claude Desktop, and
# deletes the download. Files fetched by curl are not held back by macOS, so there
# is no "Open Anyway" step.
# This file is published as install.sh at the top of github.com/jweivy/illini-companion-helper.
# To remove the helper later: "$HOME/Library/Application Support/Illini Companion/illini-helper" uninstall
set -e

# The release this script installs, and the SHA-256 of its zip. The extension's Terminal line names this
# file by its commit, so neither can be swapped for something else after the extension shipped.
version="v0.1.1"
expected="5be02b493b8571c221bf8d99dbbb6e3997e9fed1cf800ca62fa5abf4b3c767a8"

# Everything runs from one function called on the last line, so a download cut short runs nothing.
main() {
  if [ "$(uname -s)" != "Darwin" ] || [ "$(uname -m)" != "arm64" ]; then
    echo "The Illini Companion helper is built for Macs with Apple silicon (M1 or newer) only." >&2
    exit 1
  fi
  folder="$(mktemp -d)"
  trap 'rm -rf "$folder"' EXIT
  echo "Downloading the Illini Companion helper..."
  curl -fsSL -o "$folder/helper.zip" "https://github.com/jweivy/illini-companion-helper/releases/download/$version/illini-companion-helper.zip"
  if [ "$(shasum -a 256 "$folder/helper.zip" | cut -d ' ' -f 1)" != "$expected" ]; then
    echo "The download doesn't match what this installer expects, so nothing was installed. Try again, or use the .dmg from the Other apps tab." >&2
    exit 1
  fi
  unzip -q "$folder/helper.zip" -d "$folder"
  sh "$folder/Illini Companion Helper/install.sh" --claude-desktop
}

main
