################################################################################
# Homebrew                                                                     #
################################################################################

# Before Oh My Zsh, so its compinit picks up Homebrew's completions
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
ZSH=~/.local/share/oh-my-zsh
ZSH_COMPDUMP=~/.cache/zsh/zcompdump-$ZSH_VERSION  # Keep it out of ~
ZSH_CUSTOM=~/.config/zsh
ZSH_THEME=osinga

# vi-mode
VI_MODE_RESET_PROMPT_ON_MODE_CHANGE=true
VI_MODE_SET_CURSOR=true

# History
HISTFILE=~/.local/state/zsh/history  # Keep it out of ~



################################################################################
# Aliases                                                                      #
################################################################################

alias dev='cd ~/Developer'

alias dotfiles='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

alias clean='~/src/clean.sh'
alias update='~/src/update.sh'

alias :q='exit'

# Johnny.Decimal shortcuts, e.g. `cd 12` or `cd 12.03`
function cd() {
	# "AC.ID.NN" goes to that NN folder
	if [[ $1 =~ '^[0-9]{2}\.[0-9]{2}\.[0-9]{2}$' ]]; then
		builtin cd -- ~/Documents/*/*/*/${1}*/([1])

	# "AC.ID" goes to that ID folder
	elif [[ $1 =~ '^[0-9]{2}\.[0-9]{2}$' ]]; then
		builtin cd -- ~/Documents/*/*/${1}*/([1])

	# "AC-AC" goes to that area folder
	elif [[ $1 =~ '^[0-9]{2}-[0-9]{2}$' ]]; then
		builtin cd -- ~/Documents/${1}*/([1])
		ls -lhG

	# "AC" goes to that category folder
	elif [[ $1 =~ '^[0-9]{2}$' ]]; then
		builtin cd -- ~/Documents/*/${1}*/([1])
		ls -lhG

	else
		builtin cd "$@"
	fi
}



################################################################################
# Source                                                                       #
################################################################################

source $ZSH/oh-my-zsh.sh
source <(fzf --zsh)
source $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh



################################################################################
# Variables                                                                    #
################################################################################

# fzf
export FZF_COMPLETION_OPTS='--preview "cat {}"'
export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git"'
export FZF_DEFAULT_OPTS='--border --color=16,border:7 --layout=reverse --margin=0,1 --tabstop=2'

# less
export LESS='-R --tabs=2'  # -R keeps the colors Oh My Zsh's own LESS had

# Rust
export PATH="$HOMEBREW_PREFIX/opt/rustup/bin:$PATH"  # Homebrew doesn't link rustup

# Terminal
KEYTIMEOUT=1  # So Escape switches vi-mode instantly
