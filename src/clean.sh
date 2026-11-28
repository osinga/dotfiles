################################################################################
# Prepare                                                                      #
################################################################################

# Quit apps whose caches get cleaned (Mole skips apps that are running)
osascript -e 'quit app "Google Chrome"'
osascript -e 'quit app "Plex"'
osascript -e 'quit app "Spotify"'
osascript -e 'quit app "Xcode"'



################################################################################
# Clean                                                                        #
################################################################################

# Caches, logs, and old Homebrew downloads
mole clean

# Build artifacts unused for 7+ days
mole purge --yes

# Google Chrome previous versions
open "/Applications/Google Chrome.app/Contents/Frameworks/Google Chrome Framework.framework/Versions"

# Homebrew
brew autoremove
