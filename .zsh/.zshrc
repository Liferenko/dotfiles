# OPENSPEC:START
# OpenSpec shell completions configuration
fpath=("/Users/liferenko/.oh-my-zsh/custom/completions" $fpath)
autoload -Uz compinit
compinit
# OPENSPEC:END

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH
#
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Allow direnv work properly
eval "$(direnv hook zsh)"

# PATH configurations
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
export PATH="$PATH":"$HOME/.pub-cache/bin"
export PATH="/usr/local/bin:$PATH"
export PATH="/opt/homebrew/anaconda3/bin/:$PATH"
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"
# export PATH="/Users/liferenko/.codeium/windsurf/bin:$PATH"
export PATH="$PATH:/Applications/Devin.app/Contents/MacOS"

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"


# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
ulimit -S -n 2048

# VSCODE=code
export FZF_BASE=/opt/homebrew/bin/fzf
plugins=(
  zsh-autosuggestions
  git
  # vscode
  fzf
  asdf
  kubectl
  aws
  docker
  direnv
)

# K8s
source <(kubectl completion zsh)

# remap key for autosuggestions
bindkey '^ ' autosuggest-accept

source $ZSH/oh-my-zsh.sh
source ~/.config/.zsh/ci-status.zsh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Personal aliases
alias gfrstart='git flow release start'
alias gfrfinish='git flow release finish -p'
alias ctags=/opt/homebrew/bin/ctags
alias scan_ctags="ctags -R --exclude=_build --exclude=node_modules --exclude=assets --exclude='*.js' --exclude='*.html' ."
alias e=nvim
alias lg=lazygit
alias ee="scan_ctags ; nvim"
alias \?="$HOME/pets/rust/question_mark/question_mark"
alias til="nvim ~/til"
alias daily="~/pets/bash/notetaker_per_project.sh daily"
alias tlog="~/pets/bash/notetaker_per_project.sh errors-and-troubleshooting"
alias k=kubectl

# Additional environment variables
export MANPATH="/usr/local/man:$MANPATH"
export CFLAGS="-O2 -g"
export CPPFLAGS="-I/opt/homebrew/opt/openjdk@11/include"
export PKG_CONFIG_PATH="/opt/homebrew/opt/openssl@3/lib/pkgconfig"
export LDFLAGS="-L/opt/homebrew/opt/openssl@3/lib"
export CPPFLAGS="-I/opt/homebrew/opt/openssl@3/include"
export CFLAGS="-I/opt/homebrew/opt/openssl@3/include"
export C_INCLUDE_PATH=:/include:/opt/homebrew/Cellar/opus/1.3.1/include
export LIBRARY_PATH=:/lib:/usr/local/opt/openssl/lib/:/opt/homebrew/Cellar/opus/1.3.1/lib
export OPUS_PATH=/opt/homebrew/opt/opus
export C_INCLUDE_PATH=:/include:/opt/homebrew/opt/opus/include
export LIBRARY_PATH=:/lib:/usr/local/opt/openssl/lib/:/opt/homebrew/opt/opus/lib

# Source asdf
. /opt/homebrew/opt/asdf/libexec/asdf.sh

# Subrepo (if exists)
alias git-subrepo-dev="~/projects/open-source/git-subrepo/libexec/git-subrepo"
export PATH="/opt/homebrew/opt/postgresql@15/bin:$PATH"
export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"
export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"

# Added by CodeRabbit CLI installer
export PATH="/Users/liferenko/.local/bin:$PATH"

# Added by flyctl installer
export FLYCTL_INSTALL="/Users/liferenko/.fly"
export PATH="$FLYCTL_INSTALL/bin:$PATH"

if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi




# For 123charger + Ruby + bundle
. "$(brew --prefix asdf)/libexec/asdf.sh"
fpath=($(brew --prefix asdf)/share/zsh/site-functions $fpath)
autoload -Uz compinit && compinit

# For Lazysql
export XDG_CONFIG_HOME="/Users/liferenko/.config"

# for all Rust projects installed via `cargo install --path .`
export RUSTUP_HOME="$HOME/.asdf/installs/rust/1.96.0"
export RUSTUP_TOOLCHAIN="1.96.0"
export CARGO_HOME="$HOME/.asdf/installs/rust/1.96.0"
export PATH="$HOME/.asdf/installs/rust/1.96.0/bin:$PATH"

# Jujutsu merge tool
autoload -U compinit
compinit
source <(jj util completion zsh)
