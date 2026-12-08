#!/bin/bash
in=$(cat)
k=$(jq -r '.context_window.current_usage // {} | ((.input_tokens // 0) + (.cache_read_input_tokens // 0) + (.cache_creation_input_tokens // 0)) / 1000 | floor' <<<"$in")
hud=$(node "$HOME/.claude/hud/omc-hud.mjs" <<<"$in")
[ "${k:-0}" -gt 0 ] || { printf '%s\n' "$hud"; exit 0; }
printf '%s\n' "$hud" | awk -v seg="ctx:${k}k" '{ lines[NR] = $0; if (index($0, "ctx:")) target = NR } END { if (!target) target = NR; for (i = 1; i <= NR; i++) print (i == target ? lines[i] " | " seg : lines[i]) }'
