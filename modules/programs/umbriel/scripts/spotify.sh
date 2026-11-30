#!/bin/sh
spotify >/dev/null 2>&1 &
i=0
while [ "$i" -lt 60 ]; do
  out=$(umbriel windows --json 2>/dev/null)
  entry=$(printf '%s' "$out" | sed 's/},{/}\n{/g' | grep -E '"app_id":"([Ss]potify|com\.spotify\.Client)"' | head -n 1)
  id=$(printf '%s' "$entry" | sed -n 's/.*"id":"\([^"]*\)".*/\1/p')
  pad=$(printf '%s' "$entry" | sed -n 's/.*"scratchpad":"\([^"]*\)".*/\1/p')
  if [ -n "$id" ]; then
    umbriel msg window-focus "$id" >/dev/null 2>&1
    if [ "$pad" != "spotify" ]; then
      umbriel msg window-move-to-scratchpad spotify >/dev/null 2>&1
      umbriel msg window-focus "$id" >/dev/null 2>&1
    fi
    umbriel msg window-center >/dev/null 2>&1
    break
  fi
  sleep 0.2
  i=$((i + 1))
done
