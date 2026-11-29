# Interactive zsh configuration. Loaded in numeric order.
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
[[ -o interactive ]] || return
for config_file in "$XDG_CONFIG_HOME"/zsh/conf.d/*.zsh(N); do
  source "$config_file"
done
unset config_file
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
