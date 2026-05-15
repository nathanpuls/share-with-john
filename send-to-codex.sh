#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Send to Codex
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 💻

osascript <<'APPLESCRIPT'

tell application "Codex"
    activate
end tell

delay 0.5

tell application "System Events"
    keystroke "v" using command down
    delay 0.05
    keystroke space
end tell

APPLESCRIPT
