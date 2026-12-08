# ---------------------------
# Shell Options & History
# ---------------------------
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
[[ -d "${HISTFILE:h}" ]] || mkdir -p "${HISTFILE:h}"
HISTSIZE=10000
SAVEHIST=10000

setopt append_history
setopt share_history
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups
setopt interactive_comments

PROMPT_EOL_MARK=""

# ---------------------------
# Zinit & Plugins
# ---------------------------
ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
if [[ ! -d "$ZINIT_HOME" ]]; then
  mkdir -p "${ZINIT_HOME:h}"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"

zinit light zsh-users/zsh-completions
zinit light Aloxaf/fzf-tab
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting

zinit snippet OMZP::docker
zinit snippet OMZP::docker-compose
zinit snippet OMZP::sudo
zinit snippet OMZP::colored-man-pages
zinit snippet OMZP::command-not-found

autoload -Uz compinit && compinit -i
zinit cdreplay -q

# ---------------------------
# Completion & Keybindings
# ---------------------------
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color=auto $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color=auto $realpath'

ZSH_HIGHLIGHT_STYLES[comment]='fg=yellow'

bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region
bindkey '^[[3~' delete-char

# ---------------------------
# Interactive Tools & Prompt
# ---------------------------
FNM_PATH="$HOME/.local/share/fnm"
if [[ -d "$FNM_PATH" ]]; then
  path=("$FNM_PATH" $path)
  eval "$(fnm env --use-on-cd --shell zsh)"
fi

fzf_paths=(
  "/usr/share/doc/fzf/examples/key-bindings.zsh"
  "/usr/share/fzf/shell/key-bindings.zsh"
  "/usr/share/fzf/key-bindings.zsh"
  "${XDG_CONFIG_HOME:-$HOME/.config}/fzf/fzf.zsh"
  "$HOME/.fzf.zsh"
)
fzf_loaded=0
for f in "${fzf_paths[@]}"; do
  if [[ -f "$f" ]]; then
    source "$f"
    fzf_loaded=1
    break
  fi
done
(( fzf_loaded )) || bindkey '^r' history-incremental-search-backward
unset fzf_paths fzf_loaded f

eval "$(zoxide init --cmd cd zsh)"
eval "$(oh-my-posh init zsh --config ~/.poshthemes/zen.toml)"

# ---------------------------
# Aliases
# ---------------------------
alias ls='ls --color=auto'
alias vim='nvim'
alias c='clear'
alias cleanwin='find . -name "*:Zone.Identifier" -type f -delete'
alias files='nautilus'
alias tn='tmux new -s'
alias ts='tn'
alias tl='tmux ls'
alias ta='tmux attach -t'
alias tk='tmux kill-session -t'
alias ':q'='exit'