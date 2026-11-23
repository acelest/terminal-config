# terminal-config

Ma config terminal pour faire tourner plusieurs agents Claude Code en parallèle sans perdre une session.

| Fichier | Outil | Où le mettre |
|---|---|---|
| `ghostty/config` | [Ghostty](https://ghostty.org) | `~/.config/ghostty/config` |
| `herdr/config.toml` | [herdr](https://herdr.dev) 0.9 | `~/.config/herdr/config.toml` |
| `starship.toml` | [Starship](https://starship.rs) | `~/.config/starship.toml` |
| `bin/spaces` | script (herdr + jq) | `~/.local/bin/spaces` |

## Installer

```bash
git clone https://github.com/acelest/terminal-config && cd terminal-config
mkdir -p ~/.config/ghostty ~/.config/herdr ~/.local/bin
cp ghostty/config ~/.config/ghostty/config
cp herdr/config.toml ~/.config/herdr/config.toml
cp starship.toml ~/.config/starship.toml
cp bin/spaces ~/.local/bin/spaces
```

Sauvegarde tes fichiers avant si tu en as déjà. Police : JetBrainsMono Nerd Font (pour les icônes du prompt).

## Ce qui compte

- **Ghostty** : `Ctrl+V` volontairement pas bindé, sinon Claude Code ne voit plus les images collées. `Ctrl+Shift+V` colle le texte. Confirmation avant de fermer un onglet (un Claude en cours).
- **herdr** : `Alt+1..9` saute à l'agent n°1..9, `Ctrl+Shift+1..9` au projet. Les agents qui t'attendent remontent en haut, et reprennent au redémarrage.
- **spaces** : `spaces add <nom> [dossier]` crée un espace avec un Claude à gauche et un shell à droite. Puis `herdr` pour s'attacher.

## Le piège

Ne lance jamais `herdr server` depuis un shell Claude Code : les agents héritent de ses variables `CLAUDE_*` et ne sauvegardent plus leurs sessions (`claude --resume` ne marche plus). `spaces` démarre le serveur sans ces variables.
