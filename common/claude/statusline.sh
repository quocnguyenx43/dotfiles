
#!/bin/bash

input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name // "Claude"')
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // "."')
project=$(basename "$cwd")
branch=$(git -C "$cwd" branch --show-current 2>/dev/null)
context=$(echo "$input" | jq -r '.context_window.used_percentage // 0 | round')

[ -z "$branch" ] && branch="no-branch"

messages=(
  "Claude does the coding. Quoc takes the glory."
  "Powered by Claude. Approved by Quoc."
  "Making Quoc look like a 10x engineer."
  "Quoc's genius, Claude's electricity."
  "Another day, another legendary commit."
  "Turning Quoc's caffeine into production code."
  "Claude is temporary. Quoc's legacy is forever."
  "The code compiles. The legend continues."
  "Quoc writes the vision. Claude writes the bugs."
  "Building AGI, one questionable PR at a time."
  "Quoc Nguyen Engineering™ — Bugs sold separately."
  "Trust Quoc. Verify Claude."
)

message=${messages[$RANDOM % ${#messages[@]}]}

printf '\033[1;35m✦ QUOC NGUYEN\033[0m'
printf ' \033[90m│\033[0m '
printf '\033[1;36m%s\033[0m' "$model"
printf ' \033[90m│\033[0m '
printf '%s' "$project"
printf ' \033[90m│\033[0m '
printf '\033[32m%s\033[0m' "$branch"
printf ' \033[90m│\033[0m '
printf '%s%% ctx\n' "$context"

printf '\033[90m%s\033[0m\n' "$message"
