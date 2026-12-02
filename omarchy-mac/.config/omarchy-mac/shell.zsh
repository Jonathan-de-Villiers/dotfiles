# Omarchy-style shell setup. Sourced from ~/.zshrc.

# Files
if command -v eza >/dev/null; then
  alias ls='eza -lh --group-directories-first --icons=auto'
  alias lsa='ls -a'
  alias lt='eza --tree --level=2 --long --icons --git'
  alias lta='lt -a'
fi
alias ff="fzf --preview 'bat --style=numbers --color=always {}'"

# Navigation: `cd` learns your folders (zoxide), `cdi` picks one interactively
command -v zoxide >/dev/null && eval "$(zoxide init zsh --cmd cd)"
alias ..='cd ..'
alias ...='cd ../..'

# fzf: Ctrl-R history, Ctrl-T files, Alt-C dirs
command -v fzf >/dev/null && source <(fzf --zsh)

# Tools
alias n='nvim'
alias g='git'
alias lg='lazygit'
alias top='btop'
alias theme='omarchy-theme'
