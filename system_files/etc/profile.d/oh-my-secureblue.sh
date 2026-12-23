# oh-my-secureblue: light interactive-shell conveniences (bash only)
if [ -n "${BASH_VERSION:-}" ] && [[ $- == *i* ]]; then
  command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init bash)"
  command -v eza >/dev/null 2>&1 && alias ll='eza -l --git' && alias la='eza -la --git'
  [ -r /usr/share/fzf/shell/key-bindings.bash ] && . /usr/share/fzf/shell/key-bindings.bash
fi
