# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

alias reload-zsh="source ~/.zshrc"
alias edit-zsh="nvim ~/.zshrc"

# history setup
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt share_history 
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# completion using arrow keys (based on history)
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ----- Bat (better cat) -----

export BAT_THEME=tokyonight_night

# ---- Eza (better ls) -----

# default ls replacement: show hidden, human sizes, classify, dirs first, icons
alias ls='eza -ahF --group-directories-first --icons'

# long listing: hidden files, human sizes, git info, header, dirs first, icons
alias ll='eza -lah --group-directories-first --git --header --icons'

# compact one‑per‑line listing with icons, great for piping/grepping
alias l='eza --oneline --icons'

# directories only, grouped at the top, with icons
alias lsd='eza --only-dirs --group-directories-first --icons'

# long listing sorted by size, largest at the bottom, with icons
alias lS='eza -l --sort=size --reverse --icons'

# long listing sorted by modified time, newest first, with icons
alias lt='eza -l --sort=modified --reverse --icons'

# shallow tree view (2 levels) respecting .gitignore, with icons
alias ltree='eza -T --level=2 --git-ignore --icons'

# project tree (3 levels) with git status, .gitignore respected, icons
alias lproj='eza -T --level=3 --git --git-ignore --icons'

# files only, long view, sorted by size to spot big ones, with icons
alias lbig='eza --only-files -l --sort=size --reverse --icons'


# ---- Zoxide (better cd) ----
eval "$(zoxide init zsh)"

alias cd="z"

alias code="code-insiders"

