
# Autosuggestions
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Fuzzy finder
if command -v fzf >/dev/null 2>&1; then
    source <(fzf --zsh)
fi

