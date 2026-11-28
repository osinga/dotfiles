################################################################################
# Homebrew                                                                     #
################################################################################

# Install
NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Set up for the rest of this install (`.zshrc` handles new shells)
eval "$(/opt/homebrew/bin/brew shellenv)"



################################################################################
# Packages                                                                     #
################################################################################

packages=(
	fzf
	gh
	git
	httpie
	jq
	mailpit
	mole
	node
	postgresql@16
	rustup
	the_silver_searcher
	tlrc
	tmux
	vim
	zsh-syntax-highlighting
)

brew install "${packages[@]}"

# Configure
$(brew --prefix)/opt/fzf/install --all --no-bash --no-update-rc



################################################################################
# Applications                                                                 #
################################################################################

applications=(
	1password
	calibre
	claude
	claude-code
	figma
	firefox
	google-chrome
	imageoptim
	karabiner-elements
	keyboard-maestro
	plex
	sf-symbols
	spotify
	tableplus
	tor-browser
	transmission
	whatsapp
)

brew install --cask "${applications[@]}"



################################################################################
# Fonts                                                                        #
################################################################################

fonts=(
	font-iosevka
	font-new-york
	font-sf-compact
	font-sf-mono
	font-sf-pro
)

brew install --cask "${fonts[@]}"



################################################################################
# Services                                                                     #
################################################################################

brew services start mailpit
brew services start postgresql@16
