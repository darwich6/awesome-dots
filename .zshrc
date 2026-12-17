export PATH="$HOME/.local/bin:$PATH"
source "${${(%):-%N}:A:h}/.zsh_base.zsh"
if [[ -d "$HOME/github/monorepo/bin" ]]; then
  export PATH="$HOME/github/monorepo/bin:$PATH"
fi
if [[ -d /opt/homebrew/opt/mysql@8.4/bin ]]; then
  export PATH="/opt/homebrew/opt/mysql@8.4/bin:$PATH"
fi
if (( $+commands[rbenv] )); then
  eval "$(rbenv init -)"
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
