# Catppuccin Macchiato: fzf, bat, and eza.
export BAT_THEME='Catppuccin Macchiato'
export EZA_COLORS='di=38;2;138;173;244:ln=38;2;139;213;202:ex=38;2;166;218;149:fi=38;2;202;211;245:or=38;2;237;135;150:*.md=38;2;238;212;159:*.json=38;2;245;169;127'

if (( $+commands[bat] )); then
  alias cat='bat --paging=never'
  alias b='bat'
fi
if (( $+commands[eza] )); then
  alias ls='eza --group-directories-first --icons=auto'
  alias ll='eza --long --all --header --git --group-directories-first --icons=auto'
  alias la='eza --all --group-directories-first --icons=auto'
  alias lt='eza --tree --level=2 --group-directories-first --icons=auto'
fi

if (( $+commands[fzf] )); then
  export FZF_DEFAULT_OPTS="--height=60% --layout=reverse --border=rounded --info=inline --bind=ctrl-/:toggle-preview
    --color=bg+:#363a4f,bg:#24273a,spinner:#f4dbd6,hl:#ed8796
    --color=fg:#cad3f5,header:#ed8796,info:#c6a0f6,pointer:#f4dbd6
    --color=marker:#b7bdf8,fg+:#cad3f5,prompt:#c6a0f6,hl+:#ed8796
    --color=selected-bg:#494d64,border:#6e738d,label:#cad3f5"
  if (( $+commands[bat] )); then
    export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS --preview 'bat --paging=never --color=always --style=numbers --line-range=:300 -- {}'"
  fi
  export FZF_CTRL_T_OPTS="--walker=file,hidden --walker-skip=.git,node_modules,.venv --preview-window=right:55%"
  export FZF_CTRL_R_OPTS="--preview '' --preview-window=hidden --no-sort"
  export FZF_ALT_C_OPTS='--walker=dir,hidden --walker-skip=.git,node_modules,.venv'
  if (( $+commands[eza] )); then
    export FZF_ALT_C_OPTS="$FZF_ALT_C_OPTS --preview 'eza --color=always --tree --level=2 -- {}'"
  fi
  eval "$(fzf --zsh)"
fi

# z <partial directory>; zi opens the fzf directory picker.
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
