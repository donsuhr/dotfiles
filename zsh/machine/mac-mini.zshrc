DEFAULT_USER="bill"

source "$HOME/dotfiles/zsh/.zshrc"
source "$HOME/dotfiles/zsh/things/brew.zshrc"
source "$HOME/dotfiles/zsh/things/asdf.zshrc"
source "$HOME/dotfiles/zsh/things/browsers.zshrc"
source "$HOME/dotfiles/zsh/things/cargo.zshrc"
source "$HOME/dotfiles/zsh/things/daskeyboard.zshrc"
source "$HOME/dotfiles/zsh/things/fzf.zshrc"
source "$HOME/dotfiles/zsh/things/pyenv.zshrc"
source "$HOME/dotfiles/zsh/things/go.zshrc"

# Added by Windsurf
export PATH="/Users/bill/.codeium/windsurf/bin:$PATH"

export PATH="$HOME/.local/bin:$PATH"
export PATH="/usr/local/sbin:$PATH"
export PATH="$PATH:/Applications/_system/WezTerm.app/Contents/MacOS"

# opencode
export PATH="/Users/bill/.opencode/bin:$PATH"

# skip when ssh'd in, so a forwarded agent isn't clobbered
if [[ -o interactive && -z "$SSH_CONNECTION" ]]; then
  export SSH_AUTH_SOCK="$HOME/.ssh/agent.sock"
  /usr/local/bin/ssh-add -l >/dev/null 2>&1
  if [[ $? -eq 2 ]]; then   # 2 = no agent reachable
    rm -f "$SSH_AUTH_SOCK"
    /usr/local/bin/ssh-agent -a "$SSH_AUTH_SOCK" >/dev/null
  fi
  # add key only if not already loaded
  /usr/local/bin/ssh-add -l 2>/dev/null | grep -q 'github-keychain' ||
    /usr/local/bin/ssh-add -q ~/.ssh/id_ed25519_sk_keychain
  # add key only if not already loaded
  /usr/local/bin/ssh-add -l 2>/dev/null | grep -q 'github-desk' ||
    /usr/local/bin/ssh-add -q ~/.ssh/id_ed25519_sk_desk
fi
