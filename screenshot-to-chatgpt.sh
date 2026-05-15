#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Screenshot to ChatGPT
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 📸

screencapture -c

osascript <<'APPLESCRIPT'

tell application "ChatGPT"
    activate
end tell

delay 0.5

tell application "System Events"
    keystroke "v" using command down
    delay 0.05
    keystroke space
end tell

APPLESCRIPT
