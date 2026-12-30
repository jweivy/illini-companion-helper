# Illini Companion helper

The Mac helper for the [Illini Companion](https://github.com/jweivy) Chrome extension. It is only needed for one optional feature: **Share with apps on this Mac** (Settings → Other apps), which lets Claude and other apps on your Mac answer "what's due this week?" from your list. Everything else in the extension works without it.

Needs a Mac with Apple silicon (M1 or newer). No Node or other software is needed.

## Install

1. Download **illini-companion-helper.zip** from the [latest release](https://github.com/jweivy/illini-companion-helper/releases/latest) and open the zip.
2. Double-click **Install Illini Companion Helper**. macOS says it can't check it, because the helper isn't from the App Store. Click **Done**.
3. Open **System Settings**, then **Privacy & Security**. Near the bottom, click **Open Anyway** and confirm.
4. Double-click the installer once more and choose **Open**. A window says "All set."
5. In the extension, open Settings → Other apps and turn on **Share with apps on this Mac**. If Chrome asks for permission, choose **Allow**. Then reload your Canvas dashboard.

## What it does on your Mac

- **Receives your list from the extension.** It registers itself with the Chromium browsers you have (Chrome, Vivaldi, Brave, Edge, Arc, Opera, Chromium) so the extension, and only the extension, can hand it your list.
- **Saves the list to a file.** By default `~/Library/Application Support/Illini Companion/snapshot.json`. It holds what's due, what's finished and your course grades.
- **Offers the list to apps on this Mac.** A small read-only service runs in the background at `http://127.0.0.1:4124/tasks` (also `/courses` and `/snapshot`), reachable only from your own computer.
- **Connects Claude Desktop** if you have it, with two read-only tools (`list_due`, `list_courses`). Quit and reopen Claude Desktop afterwards.

## Permissions and privacy

- macOS asks you to approve the installer once (steps 2 to 4), because the helper is not signed with an Apple developer account.
- Chrome asks once to let the extension talk to the helper (step 5).
- The helper never uploads your list. An app you ask about it, such as Claude, may send what it reads to its own servers under that app's own privacy policy.
- It asks for no password and reads nothing but the list the extension hands it.

## Remove it

Double-click **Uninstall Illini Companion Helper** in the same folder. If macOS blocks it, approve it with Open Anyway, as you did for the installer. This removes the helper, its background service, the saved file and the Claude Desktop connection.
