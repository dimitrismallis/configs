# configs

My macOS terminal setup: zsh + Starship prompt, autosuggestions, syntax highlighting, fzf and eza.

## New Mac

```bash
git clone https://github.com/dimitrismallis/configs ~/configs && ~/configs/install.sh
```

Then open a new terminal window. Safe to re-run any time.

## What's here

| Folder / file | Becomes | What it is |
|---|---|---|
| `zsh/.zshrc` | `~/.zshrc` | Shell: history, completion, aliases, plugins, fzf, prompt |
| `zsh/.zprofile` | `~/.zprofile` | Puts Homebrew on the PATH |
| `starship/.config/starship.toml` | `~/.config/starship.toml` | Prompt layout and colours |
| `Brewfile` | — | Everything installed with Homebrew |
| `install.sh` | — | Installs Homebrew + Brewfile, then links the files above |

The files in your home folder are **links** into this repo (made with [GNU Stow](https://www.gnu.org/software/stow/)), so editing `~/.zshrc` edits the repo copy. Commit and push to save.

## Everyday use

- **Changed a setting:** `cd ~/configs && git commit -am "…" && git push`
- **Installed something new with brew:** `brew bundle dump --file=~/configs/Brewfile --force`, then commit
- **Secrets / machine-only settings:** put them in `~/.zshrc.local`. It's loaded automatically and never committed.

## Handy keys

- `Ctrl-R`: fuzzy-search command history
- `Ctrl-T`: fuzzy-pick a file
- `→`: accept the grey autosuggestion
- `ll`, `la`, `lt`: detailed list, hidden files, tree
