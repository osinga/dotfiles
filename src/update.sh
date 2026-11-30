################################################################################
# Update                                                                       #
################################################################################

# macOS
sudo softwareupdate --install --all

# Homebrew
brew update  # `brew upgrade` only updates Homebrew once a day
brew upgrade

# Node
npm update --global

# Rust
rustup update

# Vim
vim +PlugUpgrade +PlugUpdate +CocUpdateSync +qall

# tmux
~/.config/tmux/plugins/tpm/bin/update_plugins all
