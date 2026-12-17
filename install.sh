#!/bin/bash
# Set up this Mac's terminal from this repo. Safe to re-run.
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
PACKAGES=(zsh starship)   # folders in this repo to link into ~

say() { printf '\n\033[1;34m==>\033[0m %s\n' "$1"; }

# 1. Homebrew
if [[ ! -x /opt/homebrew/bin/brew ]]; then
  say "Installing Homebrew (asks for your Mac password)"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# 2. Everything in the Brewfile
say "Installing packages from Brewfile"
brew bundle --file="$DOTFILES/Brewfile"

# zsh refuses to load completions from group-writable folders
chmod go-w "$HOMEBREW_PREFIX/share"
chmod -R go-w "$HOMEBREW_PREFIX/share/zsh"

# 3. Link config files into ~, backing up any real files in the way
say "Linking config files"
mkdir -p "$HOME/.config"
backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
for pkg in "${PACKAGES[@]}"; do
  while IFS= read -r file; do
    rel="${file#"$DOTFILES/$pkg/"}"
    target="$HOME/$rel"
    if [[ -e "$target" && ! -L "$target" ]]; then
      mkdir -p "$backup/$(dirname "$rel")"
      mv "$target" "$backup/$rel"
      echo "  backed up ~/$rel -> $backup/$rel"
    fi
  done < <(find "$DOTFILES/$pkg" -type f)
done
stow --dir="$DOTFILES" --target="$HOME" --no-folding --restow "${PACKAGES[@]}"

rm -f "$HOME/.zcompdump"   # rebuild completions on next shell start

say "Done. Open a new terminal window."
