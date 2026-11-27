# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/N]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Only start tmux if it's not already running
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

export QT_QPA_PLATFORM=xcb
# =============================
# ZINIT
# =============================
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [[ ! -d "$ZINIT_HOME" ]]; then
  mkdir -p "$(dirname $ZINIT_HOME)"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"
# =============================
# ZINIT PLUGINS
# =============================
zinit light zsh-users/zsh-completions
autoload -Uz compinit
compinit
# Plugins that require completion
zinit light Aloxaf/fzf-tab
# Other plugins
zinit light zsh-users/zsh-autosuggestions

# Powerlevel10k prompt (config in ~/.p10k.zsh; run `p10k configure` to customize)
zinit light romkatv/powerlevel10k
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Snippets
zinit snippet OMZL::git.zsh
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::archlinux
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found
zinit cdreplay -q
zinit ice wait"0" lucid
zinit light zsh-users/zsh-syntax-highlighting
# =============================
# KEYBINDINGS
# =============================
bindkey -M viins '^F' autosuggest-accept
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region
# =============================
# HISTORY
# =============================
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase

setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.local/bin/tmux:$PATH"
export PATH="$HOME/.local/bin/java:$PATH"
export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.local/share/nvim/mason/bin:$PATH"
export PATH="/usr/lib/jvm/default/bin:$PATH"

# COMPLETION STYLING
# =============================
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no

# =============================
# FZF-TAB PREVIEWS
# =============================

# 1. Preview per File e Directory
zstyle ':fzf-tab:complete:*:*' fzf-preview '
if [ -d "$realpath" ]; then
  eza --tree --level=2 --icons --color=always "$realpath"
elif [ -f "$realpath" ]; then
  bat --style=numbers --color=always "$realpath"
fi
'

# 2. Preview per i Comandi di sistema e gli Executable (mostra la pagina MAN)
zstyle ':fzf-tab:complete:-command-:*' fzf-preview '
(man \(word ||\)word --help) 2>/dev/null | head -n 100
'

# 3. Preview per le opzioni dei comandi/Sottocomandi (es. git, systemctl)
zstyle ':fzf-tab:complete:*:options' fzf-preview 'echo $desc'
zstyle ':fzf-tab:complete:*:argument-1' fzf-preview 'echo $desc'

# 4. Preview per le Variabili d'Ambiente (es. $PATH)
zstyle ':fzf-tab:complete:(-command-|-parameter-|-brace-parameter-):*' fzf-preview '
echo ${(P)word}
'

# Make fzf-tab preview window taller
zstyle ':fzf-tab:*' fzf-flags --preview-window=right:60%:nowrap

# =============================
# FZF DEFAULT PREVIEW
# =============================
#
# =============================
# FZF CONFIGURATION
# =============================
# Opzioni generali per FZF (senza preview per non rompere Ctrl+R)
#
export FZF_DEFAULT_OPTS='
--bind ctrl-u:preview-page-up,ctrl-d:preview-page-down
'

# Preview dedicata SOLO quando cerchi i file con Ctrl+T
export FZF_CTRL_T_OPTS='
--preview "
if [ -d {} ]; then
  eza --tree --level=3 --icons --color=always {}
else
  bat --style=numbers --color=always --line-range :2000 {} 2>/dev/null || stat {}
fi
"
--preview-window=up:70%:wrap
'

# Oh My Zsh removed — plugins/themes are managed by zinit above.
# Small set of conveniences that Oh My Zsh's lib/ used to provide:
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'
take() { mkdir -p "$1" && cd "$1"; }

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi
# FZF + TMUX helpers (~/.local/bin/)
bindkey -s '^[G' 'tmux-gitrepo\n'
bindkey -s '^[T' 'tmux-sessionizer\n'
bindkey -s '^[F' 'tmux-switch\n'

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
alias ll="eza -l --icons --long --git --group-directories-first"
alias la="eza -la --icons --long --git --group-directories-first"
alias neofetch="clear && neofetch"
# alias cd="z"

# Cache fzf and zoxide init scripts: avoid spawning subprocesses on every shell
# start. The cache is regenerated automatically when the binary is updated.
_zsh_cache="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
mkdir -p "$_zsh_cache"

_fzf_cache="$_zsh_cache/fzf-init.zsh"
if [[ ! -f "$_fzf_cache" || "$(command -v fzf)" -nt "$_fzf_cache" ]]; then
  fzf --zsh >"$_fzf_cache" 2>/dev/null
fi
source "$_fzf_cache"

_zoxide_cache="$_zsh_cache/zoxide-init.zsh"
if [[ ! -f "$_zoxide_cache" || "$(command -v zoxide)" -nt "$_zoxide_cache" ]]; then
  zoxide init zsh >"$_zoxide_cache" 2>/dev/null
fi
source "$_zoxide_cache"
#if [[ -z $TMUX ]] && [[ -n $PS1 ]]; then
#  tmux new-session -A -s andrea -c "$HOME/andrea"
#fi
export PATH="$HOME/.aftman/bin:$PATH"

# opencode (v2) is installed via pacman and already on PATH — no extra entry needed.
# (The old /home/andrea/.opencode/bin path was a v1 leftover and no longer exists.)

# Vivado 2022.1 — lazy-loaded: only source settings64.sh on first use.
# Add a wrapper below if you also invoke other tools (xsim, xelab, xsct, ...).
_vivado() {
  [[ -n ${XILINX_VIVADO:-} ]] || source /home/andrea/Xilinx/Vivado/2022.1/settings64.sh
  command "$1" "${@:2}"
}
vivado() { _vivado vivado "$@"; }
vitis() { _vivado vitis "$@"; }
vitis_hls() { _vivado vitis_hls "$@"; }
# Fix: finestra bianca/vuota sotto compositor Wayland non-reparenting (niri, sway, ...)
export _JAVA_AWT_WM_NONREPARENTING=1
# Esegui il fetch solo se NON proviene da una shortcut/script
#NO_FETCH=1 tmux new-session -d -s "$session_name" -c "$selected"
#if [[ -z "$NO_FETCH" ]]; then
#neofetch
#fi
