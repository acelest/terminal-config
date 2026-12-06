#!/usr/bin/env bash
# Relie la configuration au dépôt (liens symboliques). N'installe aucun paquet.
# Tout fichier remplacé est déplacé dans un dossier de sauvegarde.
set -euo pipefail

repo=$(cd "$(dirname "$0")" && pwd -P)
backup="$HOME/.local/share/terminal-config-backup/$(date +%Y%m%d-%H%M%S)"

link() {
  local src="$repo/$1" dst="$HOME/$2"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "déjà lié   ~/$2"
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$backup/$(dirname "$2")"
    mv "$dst" "$backup/$2"
    echo "sauvegardé ~/$2"
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "lié        ~/$2"
}

link zsh/zshrc                         .zshrc
link ghostty/config.ghostty            .config/ghostty/config.ghostty
link ghostty/themes/batman-minimal     .config/ghostty/themes/batman-minimal
link ghostty/themes/batman-light       .config/ghostty/themes/batman-light
link herdr/config.toml                 .config/herdr/config.toml
link zed/settings.json                 .config/zed/settings.json
link zed/keymap.json                   .config/zed/keymap.json
link zed/snippets                      .config/zed/snippets
link claude/statusline.sh             .claude/statusline.sh
link claude/themes/batman-minimal.json .claude/themes/batman-minimal.json
link claude/themes/batman-light.json   .claude/themes/batman-light.json

# eza : modèle copié une seule fois, puis complété localement (dossiers perso)
if [ -e "$HOME/.config/eza/theme.yml" ]; then
  echo "conservé   ~/.config/eza/theme.yml"
else
  mkdir -p "$HOME/.config/eza"
  cp "$repo/eza/theme.yml" "$HOME/.config/eza/theme.yml"
  echo "copié      ~/.config/eza/theme.yml"
fi

# Claude Code : ajoute seulement la clé statusLine, sans toucher au reste
settings="$HOME/.claude/settings.json"
if ! command -v jq >/dev/null; then
  echo "jq absent : statusline non déclarée dans settings.json"
elif [ -f "$settings" ] && jq -e 'has("statusLine")' "$settings" >/dev/null; then
  echo "statusLine déjà déclarée, settings.json inchangé"
else
  tmp=$(mktemp)
  if [ -f "$settings" ]; then
    mkdir -p "$backup/.claude"
    cp "$settings" "$backup/.claude/settings.json"
    cat "$settings"
  else
    echo '{}'
  fi | jq '.statusLine = {type: "command", command: "sh ~/.claude/statusline.sh"}' >"$tmp"
  mv "$tmp" "$settings"
  echo "statusLine ajoutée à settings.json"
fi

missing=
for c in zsh git ghostty eza jq herdr claude; do
  command -v "$c" >/dev/null || missing="$missing $c"
done
[ -z "$missing" ] || echo "À installer à la main si besoin :$missing"
[ -d "$backup" ] && echo "Sauvegarde : $backup"
echo "Police attendue : JetBrainsMono Nerd Font. Thème Claude Code : /theme → Batman Minimal."
