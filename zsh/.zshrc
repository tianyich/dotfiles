# Interactive zsh configuration. Loaded in numeric order.
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
[[ -o interactive ]] || return
for config_file in "$XDG_CONFIG_HOME"/zsh/conf.d/*.zsh(N); do
  source "$config_file"
done
unset config_file
# Load highlighting after completion, widgets, and other shell integrations.
case $OSTYPE in
  darwin*) highlighting=/opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ;;
  linux*) highlighting=/usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ;;
esac
if [[ -r ${highlighting:-} ]]; then
  source "$highlighting"
fi
unset highlighting
