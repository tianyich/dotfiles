# Keep PATH entries unique and include user-installed tools.
typeset -U path fpath
path=($path "$HOME/.local/bin" "$HOME/.lmstudio/bin")
if [[ $OSTYPE == darwin* && -x /opt/homebrew/bin/brew ]]; then
  path=(/opt/homebrew/bin /opt/homebrew/sbin $path)
fi
export PATH
export STARSHIP_CONFIG="$XDG_CONFIG_HOME/starship.toml"

if [[ -z ${DOCVIEW_PDFIUM_LIB:-} ]]; then
  case $OSTYPE in
    darwin*) pdfium_lib="$HOME/pdfium/lib/libpdfium.dylib" ;;
    linux*) pdfium_lib="$HOME/pdfium/lib/libpdfium.so" ;;
  esac
  [[ -f ${pdfium_lib:-} ]] && export DOCVIEW_PDFIUM_LIB="$pdfium_lib"
  unset pdfium_lib
fi
