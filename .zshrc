
# Load modular Zsh configuration
ZSH_CONFIG="$HOME/.config/zsh"

for file in \
    options.zsh \
    exports.zsh \
    keybindings.zsh \
    plugins.zsh \
    navigation.zsh \
    functions.zsh \
    prompt.zsh \
    syntax-highlighting.zsh
do
    [[ -r "$ZSH_CONFIG/$file" ]] && source "$ZSH_CONFIG/$file"
done

unset file ZSH_CONFIG
