DEFAULT_USER="bill"
export LANG="${LANG:-en_US.UTF-8}"

source "$HOME/dotfiles/zsh/.zshrc"

export PATH="$HOME/.local/bin:$PATH"
export PATH="/opt/local/bin:/opt/local/sbin:$PATH"
export PATH="/usr/local/sbin:$PATH"

# source "$HOME/dotfiles/zsh/things/brew.zshrc"
source "$HOME/dotfiles/zsh/things/macports.zshrc"
source "$HOME/dotfiles/zsh/things/asdf.zshrc"
source "$HOME/dotfiles/zsh/things/browsers.zshrc"
source "$HOME/dotfiles/zsh/things/cargo.zshrc"
# source "$HOME/dotfiles/zsh/things/daskeyboard.zshrc"
source "$HOME/dotfiles/zsh/things/fzf.zshrc"
# source "$HOME/dotfiles/zsh/things/pyenv.zshrc"
source "$HOME/dotfiles/zsh/things/go.zshrc"
