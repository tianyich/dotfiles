# Native zsh initialization only: do not source .bash_profile.
if [[ -x "$HOME/anaconda3/bin/conda" ]]; then
  __conda_setup="$("$HOME/anaconda3/bin/conda" shell.zsh hook 2>/dev/null)"
  if [[ $? == 0 ]]; then
    eval "$__conda_setup"
  elif [[ -f "$HOME/anaconda3/etc/profile.d/conda.sh" ]]; then
    source "$HOME/anaconda3/etc/profile.d/conda.sh"
  fi
  unset __conda_setup
fi

# Prefer fnm; use nvm only when fnm is unavailable.
if (( $+commands[fnm] )); then
  eval "$(fnm env --use-on-cd --shell zsh)"
else
  export NVM_DIR="$HOME/.nvm"
  [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
fi
