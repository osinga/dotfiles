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
	ripgrep
	rustup
	tlrc
	tmux
	vim
	zsh-syntax-highlighting
)

brew install "${packages[@]}"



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
