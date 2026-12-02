#!/usr/bin/env bash

echo 'RUNNING NEW SYSTEM SETUP'

function checkBrew {
  # Check for Homebrew, install if it's missing
  if test ! "$(which brew)"; then
    echo "Installing homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi

  brew update
  brew upgrade
}

function installCorePackages {
  echo 'INSTALLING PACKAGES THROUGH BREW'
  # Installing the core stuff
  brew tap bramstein/webfonttools

  CORE_PACKAGES=(
    atuin
    bat
    coreutils
    cowsay
    dark-mode
    editorconfig
    fd
    figlet
    findutils
    fortune
    fzf
    git
    htop
    imagemagick
    jj
    jq
    lazygit
    lolcat
    moreutils
    nmap
    nnn
    ripgrep
    sfnt2woff
    sfnt2woff-zopfli
    speedtest_cli
    starship
    stow
    tealdeer
    trash
    tree
    wget
    woff2
    zellij
    zoxide
  )

  brew install "${CORE_PACKAGES[@]}"

  # Setup fzf
  "$(brew --prefix)/opt/fzf/install" --all
}

function installFish {
  echo 'INSTALLING FISH SHELL'

  # Install Fish shell
  brew install fish
  # Add fish executable path to shells file
  grep -xqF "$(which fish)" /etc/shells || which fish | sudo tee -a /etc/shells
  chsh -s "$(which fish)"
}

function installDevelopmentTools {
  echo 'INSTALLING DEV TOOLS & LANGUAGES'

  # Language runtimes (node, python, go, rust, ruby...) are managed by mise
  DEV_PACKAGES=(
    mise
    postgresql
    redis
    cmake
    ccls
  )

  brew install "${DEV_PACKAGES[@]}"

  # Global runtimes needed by the npm/pip steps below
  mise use -g node python
  eval "$(mise activate bash)"
}

function installNeovim {
  echo 'INSTALLING NEOVIM'

  # Neovim
  brew install neovim
}

function installCasks {
  # Cask time!
  brew tap homebrew/cask

  echo 'INSTALLING PACKAGES THROUGH BREW CASK'

  CASKS=(
    ghostty
    alfred
    bartender
    bettertouchtool
    dbeaver-community
    disk-inventory-x
    docker
    google-chrome
    figma
    imageoptim
    mpv
    onyx
    postman
    spotify
    the-unarchiver
  )

  brew install --cask "${CASKS[@]}"

}

function assignMpvFiletypes {
  # Set associations for new apps
  brew install duti
  MPV_FILETYPES=(
    wav
    mp3
    mp4
    ogg
    flv
    m4a
    flac
    avi
    wma
    m3u
    cue
    pls
    aiff
    mkv
  )

  for filetype in "${MPV_FILETYPES[@]}"; do
    duti -s io.mpv "$filetype" all
  done
}

function installNpmPackages {
  echo 'INSTALLING PACKAGES THROUGH NPM'

  # global js packages
  npm i -g \
    lighthouse \
    depcheck \
    neovim \
    npm-check-updates \
    prettier
}

function installPipPackages {
  echo 'INSTALLING PACKAGES THROUGH PIP'

  # global python packages
  pip3 install --user neovim
}

function setupMachine {
  echo 'SETTING DEFAULTS'

  # Show filename extensions by default
  defaults write NSGlobalDomain AppleShowAllExtensions -bool true

  echo 'SETTING UP FOLDERS'
}

checkBrew
installCorePackages
installFish
installDevelopmentTools
installNeovim

# Remove outdated versions from the cellar.
brew cleanup

installCasks
installNpmPackages
installPipPackages
assignMpvFiletypes
setupMachine

echo 'FINITO SETTING UP WOOP WOOP 🎉'
echo 'Remember you still need to download the following manually from the app store: Giphy, Amphetamine. Afinity apps, etc'
