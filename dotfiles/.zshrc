# If you come from bash you might have to change your $PATH.

export PATH=$HOME/env/bin:/usr/local/bin:/opt/homebrew/bin/:$PATH
# oh-my-zsh comes from Nix (home-manager symlink); store path is read-only so
# point the cache at a writable dir.
export ZSH="$HOME/.local/share/oh-my-zsh"
export ZSH_CACHE_DIR="$HOME/.cache/oh-my-zsh"
mkdir -p "$ZSH_CACHE_DIR"
ZSH_THEME=""
source $ZSH/oh-my-zsh.sh
export STARSHIP_CONFIG="$HOME/env/dotfiles/.config/starship.toml"
eval "$(starship init zsh)"
if  [ -x "$(command -v nvim)" ]; then
  export EDITOR='nvim'
else 
  export EDITOR='vim'
fi
export LANG=de_DE.UTF-8
export DEV_PATH="$HOME/dev"

if [ $(uname) = "Darwin" ]; then
  plugins=(git docker docker-compose podman thefuck macos iterm2)
else 
  plugins=(git)
fi

if [ -d "$HOME/env/secrets/" ]; then
  for f in $(ls ~/env/secrets/); do
  . $f
  done
fi

[ -f ~/env/shell/index.sh  ] && source ~/env/shell/index.sh 
export PATH="/nix/var/nix/profiles/default/bin/:$HOME/.local/bin:$PATH"

# opencode
export PATH=/Users/yremmet-zarotiadis/.opencode/bin:$PATH
export PATH="$HOME/.local/bin:$PATH"
