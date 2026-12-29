#!/usr/bin/env zsh

set -euo pipefail

command -v dockutil >/dev/null 2>&1

# ==============================================================================
# Directories
# ==============================================================================

mkdir -p "$HOME/work"

# ==============================================================================
# Defaults
# ==============================================================================

# Keyboard
defaults write -g ApplePressAndHoldEnabled -bool false
defaults write -g InitialKeyRepeat -int 15
defaults write -g KeyRepeat -int 2
defaults write -g NSAutomaticCapitalizationEnabled -bool false
defaults write -g NSAutomaticDashSubstitutionEnabled -bool false
defaults write -g NSAutomaticPeriodSubstitutionEnabled -bool false
defaults write -g NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write -g NSAutomaticSpellingCorrectionEnabled -bool false

# Trackpad
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write -g com.apple.trackpad.scaling -float 2.5

# Mouse
defaults write -g com.apple.mouse.scaling -float 2.5

# Dock
defaults write com.apple.dock launchanim -bool false
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock tilesize -int 35

# Menu Bar
defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true

# Dialogs
defaults write -g NSNavPanelExpandedStateForSaveMode -bool true
defaults write -g NSNavPanelExpandedStateForSaveMode2 -bool true
defaults write -g PMPrintingExpandedStateForPrint -bool true
defaults write -g PMPrintingExpandedStateForPrint2 -bool true

# Finder
defaults write -g AppleShowAllExtensions -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder NewWindowTarget -string "PfLo"
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/work/"
defaults write com.apple.finder ShowPathbar -bool true

# Scroll Reverser
defaults write com.pilotmoon.scroll-reverser ReverseMouse -bool true

# ==============================================================================
# Dock
# ==============================================================================

DOCK_APPS=(
    "/Applications/Google Chrome.app"
    "/Applications/Claude.app"
    "/System/Applications/Messages.app"
    "/System/Applications/Notes.app"
    "/Applications/Visual Studio Code.app"
    "/System/Applications/Utilities/Terminal.app"
    "/Applications/zoom.us.app"
    "/Applications/Spotify.app"
    "/System/Applications/Podcasts.app"
    "/System/Applications/Photos.app"
    "/System/Applications/System Settings.app"
)

dockutil --remove all --no-restart

for app in "${DOCK_APPS[@]}"; do
    [[ -d "$app" ]] && dockutil --add "$app" --no-restart
done

dockutil --add "$HOME/work" --view list --display folder --sort name --no-restart
[[ -d "$HOME/Downloads" ]] && dockutil --add "$HOME/Downloads" --view auto --display stack --sort datemodified --no-restart

# ==============================================================================
# Login Items
# ==============================================================================

LOGIN_ITEMS=(
    "/Applications/Google Drive.app"
    "/Applications/Rectangle.app"
    "/Applications/Scroll Reverser.app"
)

for app in "${LOGIN_ITEMS[@]}"; do
    [[ -d "$app" ]] && osascript -e "tell application \"System Events\" to make login item at end with properties {path:\"$app\", hidden:false}" || true
done

# ==============================================================================
# Restart
# ==============================================================================

killall cfprefsd || true
killall ControlCenter || true
killall Dock || true
killall Finder || true
