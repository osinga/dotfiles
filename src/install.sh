################################################################################
# Homebrew                                                                     #
################################################################################

# Install Homebrew, which also installs the Command Line Tools (and with them git)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Set up Homebrew for the rest of this install (`.zshrc` handles new shells)
eval "$(/opt/homebrew/bin/brew shellenv)"



################################################################################
# Dotfiles                                                                     #
################################################################################

# A bare repository with ~ as its work tree
git clone --bare https://github.com/osinga/dotfiles.git ~/.dotfiles
git --git-dir="$HOME/.dotfiles" --work-tree="$HOME" checkout --force

# So `dotfiles status` doesn't list every file in ~
git --git-dir="$HOME/.dotfiles" config status.showUntrackedFiles no

# Hide `src` in Finder
chflags hidden ~/src



################################################################################
# Install                                                                      #
################################################################################

[[ -z $CI ]] && sudo softwareupdate --install --all
source ~/src/brew.sh
source ~/src/macos.sh
