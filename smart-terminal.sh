#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Smart Terminal
# @raycast.mode silent
# @raycast.icon 🖥️

CMD="$(pbpaste)"

SAFE_REGEX='^(git|npm|pnpm|yarn|node|python3|code|open|ls|pwd|cd|mkdir|touch|say)[[:space:]]'
DANGEROUS_REGEX='(sudo|rm[[:space:]]|mv[[:space:]]|chmod|chown|curl|wget|ssh|scp|dd|mkfs|diskutil|\|\||&&|>|<|;)'

if [[ "$CMD" =~ $SAFE_REGEX ]] && [[ ! "$CMD" =~ $DANGEROUS_REGEX ]]; then
  osascript - "$CMD" <<'APPLESCRIPT'
on run argv
  tell application "Terminal"
    activate
    do script item 1 of argv
  end tell
end run
APPLESCRIPT
else
  osascript <<'APPLESCRIPT'
tell application "Terminal"
  activate
end tell

delay 0.3

tell application "System Events"
  keystroke "v" using command down
end tell
APPLESCRIPT
fi