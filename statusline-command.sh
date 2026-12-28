#!/bin/bash
# Claude Code status line: shows context usage and total session cost.

input=$(cat)

# Model display name
model_name=$(echo "$input" | jq -r '.model.display_name // empty')

# Context window usage (pre-calculated percentage used, if available)
used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

# Total cost of the session (USD), if the field is provided
cost_usd=$(echo "$input" | jq -r '.cost.total_cost_usd // empty')

model_str=""
if [ -n "$model_name" ]; then
  model_str="$model_name"
fi

context_str=""
if [ -n "$used_pct" ]; then
  context_str=$(printf "Context: %.0f%% used" "$used_pct")
fi

cost_str=""
if [ -n "$cost_usd" ]; then
  cost_str=$(printf "Cost: \$%.2f" "$cost_usd")
fi

parts=()
[ -n "$model_str" ] && parts+=("$model_str")
[ -n "$context_str" ] && parts+=("$context_str")
[ -n "$cost_str" ] && parts+=("$cost_str")

if [ ${#parts[@]} -eq 0 ]; then
  printf "\033[2m(no context/cost data yet)\033[0m"
else
  IFS=' | '
  out="${parts[0]}"
  for p in "${parts[@]:1}"; do
    out="$out | $p"
  done
  printf "\033[2m%s\033[0m" "$out"
fi
