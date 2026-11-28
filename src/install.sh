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

# Clone the dotfiles into a bare repository
git clone --bare https://github.com/osinga/dotfiles.git ~/.dotfiles

# Check out the content from the bare repository
git --git-dir="$HOME/.dotfiles" --work-tree="$HOME" checkout --force

# Set the `showUntrackedFiles` flag for this clone
git --git-dir="$HOME/.dotfiles" config status.showUntrackedFiles no

# Hide the `src` folder
chflags hidden ~/src



################################################################################
# Install                                                                      #
################################################################################

[[ -z $CI ]] && sudo softwareupdate --install --all   # Install macOS updates
source ~/src/brew.sh                # Install packages, applications, and fonts
source ~/src/macos.sh               # Set macOS specific settings
