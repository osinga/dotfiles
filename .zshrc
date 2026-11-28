################################################################################
# Homebrew                                                                     #
################################################################################

# Set PATH, HOMEBREW_PREFIX, and completions (before Oh My Zsh runs compinit)
eval "$(/opt/homebrew/bin/brew shellenv)"



################################################################################
# Oh My Zsh                                                                    #
################################################################################

# Plugins
plugins=(
	git
	vi-mode
)

# Settings
ZSH=~/.local/share/oh-my-zsh                        # Set the folder path
ZSH_COMPDUMP=~/.cache/zsh/zcompdump-$ZSH_VERSION    # Keep the completion cache out of ~
ZSH_CUSTOM=~/.config/zsh                            # Set the custom folder path
ZSH_THEME=osinga                                    # Set the terminal theme

# vi-mode
VI_MODE_RESET_PROMPT_ON_MODE_CHANGE=true            # Update the mode indicator
VI_MODE_SET_CURSOR=true                             # Change the cursor shape per mode

# History
HISTFILE=~/.local/state/zsh/history                 # Keep the history file out of ~



################################################################################
# Aliases                                                                      #
################################################################################

# Go to the Development directory
alias dev='cd ~/Developer'

# Direct access to the Dotfiles repository
alias dotfiles='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

# Maintenance scripts
alias clean='~/src/clean.sh'
alias update='~/src/update.sh'

# Vim-style exit
alias :q='exit'

# JD navigation
function cd() {
	# If arg is "AC.ID.NN" go to NN folder
	if [[ $1 =~ '^[0-9]{2}\.[0-9]{2}\.[0-9]{2}$' ]]; then
		builtin cd -- ~/Documents/*/*/*/${1}*/([1])

	# If arg is "AC.ID" go to ID folder
	elif [[ $1 =~ '^[0-9]{2}\.[0-9]{2}$' ]]; then
		builtin cd -- ~/Documents/*/*/${1}*/([1])

	# If arg is "AC-AC" go to Area folder
	elif [[ $1 =~ '^[0-9]{2}-[0-9]{2}$' ]]; then
		builtin cd -- ~/Documents/${1}*/([1])
		ls -lhG

	# If arg is "AC" go to Category folder
	elif [[ $1 =~ '^[0-9]{2}$' ]]; then
		builtin cd -- ~/Documents/*/${1}*/([1])
		ls -lhG

	# Otherwise call `cd` normally
	else
		builtin cd "$@"
	fi
}



################################################################################
# Source                                                                       #
################################################################################

source $ZSH/oh-my-zsh.sh
source ~/.config/op/plugins.sh
source ~/.fzf.zsh
source $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh



################################################################################
# Variables                                                                    #
################################################################################

# fzf
export FZF_COMPLETION_OPTS='--preview "cat {}"'     # Add a preview window
export FZF_DEFAULT_COMMAND='ag --hidden -g ""'      # Set the default source
export FZF_DEFAULT_OPTS='--border --color=16,border:7 --layout=reverse --margin=0,1'

# less
export LESS='-R --tabs=2'                           # Keep colors and show tabs 2 wide

# Rust
export PATH="$HOMEBREW_PREFIX/opt/rustup/bin:$PATH"

# Terminal
KEYTIMEOUT=1                                        # Kill the lag
export TERM=xterm-256color-italic                   # Enable italics
