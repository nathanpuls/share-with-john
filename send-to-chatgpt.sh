#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Send to ChatGPT
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🤖

osascript <<'APPLESCRIPT'

tell application "ChatGPT"
    activate
end tell

delay 0.4

tell application "System Events"
    keystroke "v" using command down
    delay 0.05
    keystroke space
end tell

APPLESCRIPT