# Install

- [homebrew](http://brew.sh/)
- [old IE Virtual Machines](https://gist.github.com/zmwangx/e728c56f428bc703c6f6)
- [oh-my-zsh](https://github.com/robbyrussell/oh-my-zsh)
- vim plugin manager
  1. `curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim`
  2. `:PlugInstall`

- asdf
  [instructions](https://asdf-vm.com/#/core-manage-asdf-vm?id=install-asdf-vm)
  `asdf plugin add nodejs https://github.com/asdf-vm/asdf-nodejs.git`
  `asdf install nodejs lts` `asdf set -u nodejs lts`

- enable zsh z plugin `touch ~/.z`

- terminal font
- - [RobotoMono](https://github.com/ryanoasis/nerd-fonts/releases/download/v2.1.0/RobotoMono.zip)
- - [SauceCodePro](https://github.com/ryanoasis/nerd-fonts/releases/download/v2.1.0/SourceCodePro.zip)

## New machine setup

Assumes repo is at `~/dotfiles`. Replace `<machine>` (e.g. `mac-mini`).

- packages: `brew bundle --file ~/dotfiles/Brewfile`

### zsh

Install oh-my-zsh first (it replaces `~/.zshrc`).

1. add `zsh/machine/<machine>.zshrc` (copy an existing one, then edit)
2. add to `~/.zshrc`:

```bash
source $HOME/dotfiles/zsh/machine/<machine>.zshrc
```

### Bitwarden Secrets (bws) token

Keep it in macOS Keychain, not in `~/.zshrc`.

1. store it (prompts for token; rerun to rotate):

```bash
security add-generic-password -U -a "$USER" -s bws-access-token -w
```

2. add to `~/.zshrc`:

```bash
export BWS_ACCESS_TOKEN="$(security find-generic-password -a "$USER" -s bws-access-token -w)"
```

Over SSH, run `security unlock-keychain` first.

### vim

1. add `vim/machine/<machine>.vim` (copy an existing one, set
   `coc_config_home` to `~/dotfiles/vim/coc/<machine>`)
2. add `vim/coc/<machine>/coc-settings.json`
3. link:

```bash
ln -s ~/dotfiles/vim/machine/<machine>.vim ~/.vimrc
```

## Apps

Skip any you don't need.

### nvim

```bash
mkdir -p ~/.config
ln -s ~/dotfiles/config/nvim ~/.config/nvim
```

### tmux

Copy the stub (it sources `tmux/.tmux.conf`):

```bash
cp -i ~/dotfiles/tmux/.tmux.conf-stub-mac ~/.tmux.conf
```

### git

Config and global ignore (git reads `~/.config/git/` automatically). Link the
files separately, not the folder: git can write a plaintext `credentials` file
there, which would land in this repo.

```bash
mkdir -p ~/.config/git
ln -s ~/dotfiles/config/git/config ~/.config/git/config
ln -s ~/dotfiles/config/git/ignore ~/.config/git/ignore
```

### delta

Copy, don't symlink (symlink isn't followed):

```bash
mkdir -p ~/.config/delta
cp -i ~/dotfiles/config/delta/themes.gitconfig ~/.config/delta/themes.gitconfig
```

Then update `~/.gitconfig`, see [lazygit notes](config/lazygit/README.md).

### lazygit

```bash
mkdir -p ~/.config/lazygit
ln -s ~/dotfiles/config/lazygit/config.yml ~/.config/lazygit/config.yml
```

### starship

```bash
mkdir -p ~/.config
ln -s ~/dotfiles/config/starship.toml ~/.config/starship.toml
```

### wezterm

```bash
ln -s ~/dotfiles/wezterm/wezterm.lua ~/.wezterm.lua
```

### ghostty

```bash
mkdir -p ~/.config/ghostty
ln -s ~/dotfiles/config/ghostty/config ~/.config/ghostty/config
```

### alacritty

```bash
mkdir -p ~/.config/alacritty
ln -s ~/dotfiles/config/alacritty/alacritty.toml ~/.config/alacritty/alacritty.toml
git clone https://github.com/alacritty/alacritty-theme ~/.config/alacritty/themes
```

### cspell

macOS reads `~/Library/Preferences/cspell`:

```bash
mkdir -p ~/.config ~/Library/Preferences
ln -s ~/dotfiles/config/cspell ~/.config/cspell
ln -s ~/dotfiles/config/cspell ~/Library/Preferences/cspell
```

### vscode

```bash
mkdir -p ~/Library/Application\ Support/Code/User
ln -s ~/dotfiles/config/vscode/settings.json ~/Library/Application\ Support/Code/User/settings.json
```

### agents (Claude)

```bash
mkdir -p ~/.claude
ln -s ~/dotfiles/config/agents/AGENTS.md ~/.claude/CLAUDE.md
ln -s ~/dotfiles/config/agents/rules ~/.claude/rules
```

### iterm2

Load from inside the app, files in `~/dotfiles/iterm2`.

### alfred

Load from inside the app, files in `~/dotfiles/alfred`.

## Change some defaults

- `defaults write com.apple.Finder AppleShowAllFiles true` `killall Finder`
- have TextEdit open a new document:
  `defaults write -g NSShowAppCentricOpenPanelInsteadOfUntitledFile -bool false`
- verbose boot: `sudo nvram boot-args="-v"`
- `defaults write -g KeyRepeat -float 1.5` # normal minimum is 2 (30 ms)
- `defaults write -g NSQuitAlwaysKeepsWindows -bool false` # don't reopen apps
