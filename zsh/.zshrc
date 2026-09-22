# Anderson's shell — oh-my-zsh base. Secrets go in ~/.zshrc.local (never commit).
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)
source "$ZSH/oh-my-zsh.sh"

# Dev stack (all guarded — no-ops when a tool isn't installed)
export NVM_DIR="$HOME/.nvm"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
export BUN_INSTALL="$HOME/.bun"
export ENCORE_INSTALL="$HOME/.encore"
[[ -r "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"

# Android / React Native
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT="$HOME/Android/Sdk"

# PATH
typeset -U path
path=("$HOME/.local/bin" "$HOME/bin" "$BUN_INSTALL/bin" "$ENCORE_INSTALL/bin"
      "$ANDROID_HOME/emulator" "$ANDROID_HOME/platform-tools"
      "$ANDROID_HOME/cmdline-tools/latest/bin" $path)
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"

# Local secrets (git-ignored everywhere). Example contents:
#   export SONARQUBE_TOKEN="..."
#   export SONARQUBE_ORG="..."
[[ -r "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

# Shell niceties (guarded)
(( $+commands[atuin] )) && eval "$(atuin init zsh)"
(( $+commands[ng] )) && source <(ng completion script)
[[ -x /usr/bin/lesspipe ]] && eval "$(SHELL=/bin/sh lesspipe)"
[[ -x /usr/bin/dircolors ]] && eval "$(dircolors -b)"

# Git aliases
alias gs="git status"
alias ga="git add"
alias gaa="git add ."
alias gc="git commit -m"
alias gd="git diff"
alias gl="git log --oneline"
alias gb="git branch"
alias gba="git branch -a"
alias gcb="git checkout -b"
alias gcm="git checkout master"
alias gcd="git checkout develop"
alias gm="git merge"
alias gp="(git checkout develop 2>/dev/null || git checkout master 2>/dev/null || git checkout main 2>/dev/null) && git pull"
alias gps="git push"
alias gst="git stash"
alias gstp="git stash pop"
alias grh="git reset --hard"
alias grs="git reset --soft"
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
