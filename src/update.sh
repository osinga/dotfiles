################################################################################
# Update                                                                       #
################################################################################

# macOS
sudo softwareupdate --install --all # Install macOS updates

# Homebrew
brew update                         # Update to the latest version of Homebrew
brew upgrade                        # Upgrade any already installed formulae

# Node
npm update --global                 # Update all global packages

# Rust
rustup update                       # Update the Rust toolchains

# Vim
vim +PlugUpgrade +PlugUpdate +CocUpdateSync +qall   # Update all Vim plugins

# tmux
~/.config/tmux/plugins/tpm/bin/update_plugins all   # Update all tmux plugins
