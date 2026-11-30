if [[ $OSTYPE == darwin* ]]; then
  python_bin=/Library/Frameworks/Python.framework/Versions/3.10/bin
  [[ -d $python_bin ]] && path=("$python_bin" $path)
  unset python_bin
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
  fi
fi
