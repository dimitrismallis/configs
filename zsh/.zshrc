# ── History ────────────────────────────────────────────────
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY          # share history across open tabs
setopt HIST_IGNORE_ALL_DUPS   # drop older duplicates
setopt HIST_IGNORE_SPACE      # commands starting with a space aren't saved
setopt HIST_REDUCE_BLANKS
setopt EXTENDED_HISTORY

# ── General ────────────────────────────────────────────────
setopt AUTO_CD                # type a folder name to cd into it
setopt AUTO_PUSHD PUSHD_IGNORE_DUPS PUSHD_SILENT
setopt INTERACTIVE_COMMENTS
setopt NO_BEEP

# Up/Down arrows search history for what you've already typed
autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
# Option-Left/Right to jump words
bindkey '^[[1;3D' backward-word
bindkey '^[[1;3C' forward-word

# ── Completion ─────────────────────────────────────────────
if [[ -n "$HOMEBREW_PREFIX" ]]; then
  FPATH="$HOMEBREW_PREFIX/share/zsh-completions:$HOMEBREW_PREFIX/share/zsh/site-functions:$FPATH"
fi
autoload -Uz compinit
compinit -d ~/.zcompdump
zstyle ':completion:*' menu select                          # arrow-key menu
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'   # case-insensitive
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*:descriptions' format '%F{magenta}-- %d --%f'
zstyle ':completion:*' group-name ''

# ── Aliases ────────────────────────────────────────────────
export CLICOLOR=1
if command -v eza >/dev/null; then
  alias ls='eza --group-directories-first'
  alias ll='eza -la --git --group-directories-first --time-style=relative'
  alias la='eza -a --group-directories-first'
  alias lt='eza --tree --level=2 --git-ignore'
else
  alias ll='ls -lAh'
  alias la='ls -A'
fi
alias ..='cd ..'
alias ...='cd ../..'
alias reload='source ~/.zshrc'

# ── fzf: Ctrl-R history search, Ctrl-T file picker ─────────
if command -v fzf >/dev/null; then
  export FZF_DEFAULT_OPTS='--height 40% --layout reverse --border rounded --info inline'
  # Ctrl-T previews files and folders
  export FZF_CTRL_T_OPTS="--preview '[[ -d {} ]] && eza --tree --level=1 --color=always {} || head -100 {}'"
  source <(fzf --zsh)
fi

# ── Plugins (Homebrew) ─────────────────────────────────────
if [[ -n "$HOMEBREW_PREFIX" ]]; then
  [[ -f $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
    source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086'
  # Must be sourced last among plugins
  [[ -f $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
    source $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# ── Prompt ─────────────────────────────────────────────────
command -v starship >/dev/null && eval "$(starship init zsh)"

# ── Machine-specific / secret settings (not in git) ────────
if [[ -f ~/.zshrc.local ]]; then source ~/.zshrc.local; fi
