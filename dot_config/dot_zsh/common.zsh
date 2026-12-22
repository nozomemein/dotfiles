# The only Neovim config is ~/.config/tvim (see dot_config/tvim). Exporting the
# app name makes every nvim started from an interactive shell load it,
# including $EDITOR.
export NVIM_APPNAME="tvim"
export VISUAL="nvim"
export EDITOR="nvim"

# ---- helpers ----
path_prepend() { [[ -d "$1" ]] && path=("$1" $path); }
path_append()  { [[ -d "$1" ]] && path+=("$1"); }

# homebrew
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

# zsh's path array: unique
typeset -U path PATH

# ---- aliases (common) ----
alias g='git'
alias ls='eza'
alias ll='ls -l'
alias gl='g log --oneline'
alias gss='g status -sb'
alias cz='chezmoi'
alias cat='bat'
alias ccdang="claude --dangerously-skip-permissions"
alias codexdang="codex --dangerously-bypass-approvals-and-sandbox"
alias tvim="nvim"
alias tv="nvim"
alias tailscale="/Applications/Tailscale.app/Contents/MacOS/Tailscale"


# pure
fpath+=("$(brew --prefix)/share/zsh/site-functions")
autoload -U promptinit; promptinit
prompt pure

# bind fix
bindkey '^R' history-incremental-search-backward
bindkey '^A' beginning-of-line
bindkey '^E' end-of-line
bindkey -M viins '^F' forward-char
bindkey -M viins '^B' backward-char

# auto suggestions
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
# syntax highlighting
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# rbenv
eval "$(rbenv init - zsh)"

# asdf
export ASDF_DATA_DIR="$HOME/.asdf"
path_prepend "$ASDF_DATA_DIR/shims"

# cargo
path_prepend "$HOME/.cargo/bin"

export PNPM_HOME="$HOME/Library/pnpm"
path_prepend "$PNPM_HOME/bin"

# java
path_prepend "$(brew --prefix)/opt/openjdk/bin"

# claude
path_prepend "$HOME/.local/bin"

# zoxide
eval "$(zoxide init zsh)"

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# ghcup
[ -f "$HOME/.ghcup/env" ] && . "$HOME/.ghcup/env"

# conf.d loader
for _f in "${HOME}/.config/.zsh/conf.d/"*.zsh(N); do
  source "$_f"
done
unset _f
