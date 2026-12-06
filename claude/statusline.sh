#!/bin/sh
# Statusline Batman Minimal, étiquette façon Margiela (une ligne, sans réseau).
# ⠁ MODÈLE ⠈   effort   dossier (italique)   branche ●   contexte utilisé
# Une donnée absente n'est pas affichée. ● = modifications non validées.
input=$(cat)
get() { printf '%s' "$input" | jq -r "$1 // empty"; }

model=$(get '.model.display_name')
effort=$(get '.effort.level')
dir=$(get '.workspace.current_dir')
ctx=$(get '.context_window.used_percentage | numbers | round')

esc=$(printf '\033')
amber="${esc}[38;2;242;194;48m"
grey="${esc}[38;2;142;142;147m"
text="${esc}[38;2;232;230;225m"
dim="${esc}[38;2;74;74;80m"
red="${esc}[38;2;217;112;112m"
bold="${esc}[1m"
italic="${esc}[3m"
reset="${esc}[0m"
sep="    "

stitch_left=$(printf '\342\240\201')     # U+2801
stitch_right=$(printf '\342\240\210')    # U+2808
icon_dir=$(printf '\357\201\273')        # U+F07B
icon_git=$(printf '\356\202\240')        # U+E0A0

upper=$(printf '%s' "$model" | tr '[:lower:]' '[:upper:]')
line="${amber}${stitch_left}${reset} ${bold}${text}${upper}${reset} ${amber}${stitch_right}${reset}"
[ -n "$effort" ] && line="$line$sep${grey}${effort}${reset}"

if [ -n "$dir" ]; then
  case $dir in
    "$HOME") short='~' ;;
    *) short=${dir##*/} ;;
  esac
  line="$line$sep${amber}${icon_dir}${reset}  ${italic}${text}${short}${reset}"
  branch=$(git -C "$dir" branch --show-current 2>/dev/null)
  if [ -n "$branch" ]; then
    line="$line  ${amber}${icon_git}${reset} ${grey}${branch}${reset}"
    [ -n "$(git --no-optional-locks -C "$dir" status --porcelain 2>/dev/null | head -n 1)" ] &&
      line="$line ${amber}●${reset}"
  fi
fi

if [ -n "$ctx" ]; then
  color=$amber
  [ "$ctx" -ge 80 ] && color=$red
  filled=$(( (ctx + 5) / 10 ))
  [ "$filled" -gt 10 ] && filled=10
  full= empty= i=0
  while [ "$i" -lt 10 ]; do
    if [ "$i" -lt "$filled" ]; then full="${full}█"; else empty="${empty}░"; fi
    i=$((i + 1))
  done
  line="$line$sep${color}${full}${dim}${empty}${reset} ${text}${ctx} %${reset}"
fi

printf '%s\n' "$line"
