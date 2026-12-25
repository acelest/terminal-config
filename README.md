# terminal-config

Terminal sombre et minimal « Batman », identique d'une machine à l'autre.

| Dossier | Contenu |
|---|---|
| `ghostty/` | configuration et thème `batman-minimal` |
| `zsh/` | prompt, historique, complétion, suggestions, alias `ls` `ll` `la` `lt` |
| `eza/` | couleurs et icônes des dossiers |
| `herdr/` | thème Herdr |
| `zed/` | réglages et couleurs Zed |
| `claude/` | statusline et thème Claude Code |

## Prérequis

Ghostty, Zsh, Git, `jq`, `eza`, la police
[JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads).
Optionnels : `zsh-autosuggestions`, Herdr, Zed, Claude Code, NVM.

Ubuntu : `sudo apt install zsh git jq eza zsh-autosuggestions`

Mac : tout vient du `Brewfile` de [claude-brain](https://github.com/acelest/claude-brain) (dossier `mac/`).

## Installer

```bash
git clone https://github.com/acelest/terminal-config.git ~/Projects/terminal-config
bash ~/Projects/terminal-config/install.sh
```

Les fichiers existants sont sauvegardés dans
`~/.local/share/terminal-config-backup/`.

## Mettre à jour

```bash
git -C ~/Projects/terminal-config pull
```

Les fichiers sont des liens vers le dépôt : modifier la configuration revient à
modifier le dépôt. Il reste à valider et pousser.

## Propre à une machine

- Zsh : `~/.zshrc.local`, jamais versionné.
- Icônes de dossiers personnels : `~/.config/eza/theme.yml`, copié une seule
  fois depuis `eza/theme.yml` puis complété sur la machine.

## Ne jamais ajouter

Jetons, identifiants, `settings.json` complet de Claude Code, historiques.
