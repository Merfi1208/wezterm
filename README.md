# WezTerm

Ma configuration personnelle pour [WezTerm](https://wezterm.org/), un émulateur de terminal rapide et cross-platform, écrit en Rust et configurable en Lua.

## Installation

Installer la version nightly via Homebrew :

```bash
brew install --cask wezterm@nightly
```
## Configuration du terminfo

Pour que la configuration fonctionne correctement, il faut installer le terminfo WezTerm :

```bash
tempfile=$(mktemp) \
  && curl -o $tempfile https://raw.githubusercontent.com/wezterm/wezterm/main/termwiz/data/wezterm.terminfo \
  && tic -x -o ~/.terminfo $tempfile \
  && rm $tempfile
```

Cette étape télécharge la définition terminfo de WezTerm et l'installe dans `~/.terminfo`, ce qui permet aux applications en ligne de commande de reconnaître correctement les capacités du terminal (couleurs, séquences d'échappement, etc.).
