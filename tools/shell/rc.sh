# bash / zsh 共通の対話シェル設定（エイリアス）。
# .bashrc と .zshrc から source する。

alias rm='rm -i'
alias mv='mv -i'
alias cp='cp -i'

case "$(uname)" in
Darwin)
  alias ls="ls -G"
  alias ll="ls -lG"
  alias la="ls -laG"
  ;;
Linux)
  alias ls="ls --color"
  alias ll="ls -l --color"
  alias la="ls -la --color"
  ;;
esac

# プロンプト。starship を入れていない環境（コンテナ）では何もしない
if command -v starship >/dev/null 2>&1; then
  if [ -n "$ZSH_VERSION" ]; then
    eval "$(starship init zsh)"
  elif [ -n "$BASH_VERSION" ]; then
    eval "$(starship init bash)"
  fi
fi
