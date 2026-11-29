# Keep application titles (e.g. Codex status) while a command is running.
# At the shell prompt, replace the inherited hostname with the directory name.
if [[ -n "$TMUX" ]]; then
  autoload -Uz add-zsh-hook
  _user_tmux_prompt_title() {
    local title="${PWD:t}"
    [[ "$PWD" == "$HOME" ]] && title='~'
    [[ -n "$title" ]] || title='/'
    title="${title//[[:cntrl:]]/}"
    printf '\033]2;%s\007' "$title"
  }
  add-zsh-hook -d precmd _user_tmux_prompt_title
  add-zsh-hook precmd _user_tmux_prompt_title
fi
