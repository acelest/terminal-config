# terminal-config

Terminal sombre et minimal « Batman », identique d'une machine à l'autre.

| Dossier | Contenu |
|---|---|
| `ghostty/` | configuration et thème `batman-minimal` |
| `zsh/` | prompt, historique, complétion, alias `eza` |
| `herdr/` | thème Herdr |
| `claude/` | statusline et thème Claude Code |

## Prérequis

Ghostty, Zsh, Git, `jq`, `eza`, la police
[JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads).
Optionnels : `zsh-autosuggestions`, Herdr, Claude Code, NVM.

Ubuntu : `sudo apt install zsh git jq eza zsh-autosuggestions`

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

À mettre dans `~/.zshrc.local`, jamais versionné.

## Ne jamais ajouter

Jetons, identifiants, `settings.json` complet de Claude Code, historiques.
