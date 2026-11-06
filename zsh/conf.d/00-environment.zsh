# Keep PATH entries unique, with Homebrew tools first.
typeset -U path fpath
path=(/opt/homebrew/bin /opt/homebrew/sbin $path "$HOME/.local/bin" "$HOME/.lmstudio/bin")
export PATH
export STARSHIP_CONFIG="$XDG_CONFIG_HOME/starship.toml"
export DOCVIEW_PDFIUM_LIB="$HOME/pdfium/lib/libpdfium.dylib"
