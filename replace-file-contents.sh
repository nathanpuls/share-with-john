#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Replace File Contents
# @raycast.mode silent
# @raycast.icon 📝

osascript <<'APPLESCRIPT'
tell application "System Events"
    keystroke "a" using command down
    delay 0.1
    keystroke "v" using command down
    delay 0.1
    keystroke "s" using command down
end tell
APPLESCRIPT
