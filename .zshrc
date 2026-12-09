# Environment & Path Setup
export HOMEBREW_NO_AUTO_UPDATE=0
export HOMEBREW_NO_ENV_HINTS=1
export LANG="en_US.UTF-8"
export XDG_DATA_DIRS="/opt/homebrew/share:${XDG_DATA_DIRS}"
export ZSH="$HOME/.oh-my-zsh"

export PATH="/opt/homebrew/bin:$PATH"
export PATH="/opt/homebrew/sbin:$PATH"
export PATH=$PATH:/Users/d4nh/.spicetify
export PATH="/Users/d4nh/.local/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export PNPM_HOME="/Users/d4nh/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac

# Oh My Zsh conf
ZSH_THEME="bira"
zstyle ':omz:update' mode auto
HIST_STAMPS="yyyy-mm-dd"
ZSH_DISABLE_COMPFIX="true" # Skip redundant compinit security checks for faster startup
DISABLE_UNTRACKED_FILES_DIRTY="true" # Speed up git status checks in large repositories

plugins=(
  git
  history
  sudo
  zsh-autosuggestions
  zsh-syntax-highlighting
)

# Base16 Shell
BASE16_SHELL="$HOME/.config/base16-shell/"
if [[ -n "$PS1" && -s "$BASE16_SHELL/profile_helper.sh" ]]; then
  source "$BASE16_SHELL/profile_helper.sh"
fi

source "$ZSH/oh-my-zsh.sh"

# History & Shell Behavior
export HISTSIZE=10000
export SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt SHARE_HISTORY

# Automatic env switching
autoload -Uz add-zsh-hook
auto_env() {
  if [[ -f .env ]]; then
    set -a
    source .env
    set +a
    echo "Loaded environment from .env"
  fi
}
add-zsh-hook chpwd auto_env

# Local AI conf
export MLX_MODEL="mlx-community/Qwen3.5-9B-MLX-4bit"
export MLX_PORT="11434"

qwen() {
  echo "Starting MLX server with $MLX_MODEL on port $MLX_PORT..."
  kapitsa serve --model 9b --port "$MLX_PORT"
}

# Aliases & Startup Output
alias lt="tree -L 1 -C -N --dirsfirst"
alias lta="tree -L 1 -C -N -a --dirsfirst"

# Only run fastfetch in interactive shells to avoid breaking scripts/IDEs
[[ -o interactive ]] && fastfetch
