#!/usr/bin/env bash

if test ! $(which brew); then
  echo "Installing homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

echo "Updating homebrew recipes..."
brew update

echo "Updating existing binaries"
brew upgrade

brew tap sanemat/font
brew tap cloudfoundry/tap
brew tap oven-sh/bun
brew tap mongodb/brew
brew tap osx-cross/avr
brew tap johanhaleby/kubetail
brew tap daipeihust/tap
brew tap jorgerojas26/lazysql
brew tap mike-engel/jwt-cli
brew tap y3owk1n/tap

brew install java

binaries=(
  act
  aicommit2
  argo
  avr-gcc
  awscli
  bat
  btop
  bufbuild/buf/buf
  bun
  coreutils
  claude-code
  cloud-sql-proxy
  codex
  crit
  difftastic
  direnv
  eza
  entr
  fastfetch
  fblog
  fd
  ffmpeg
  fish
  fzf
  gemini-cli
  gh
  ghq
  gifsicle
  git-delta
  git-filter-repo
  gnu-sed
  go
  golangci-lint
  gpg
  graphviz
  harlequin
  herdr
  httpie
  hunk
  im-select
  jwt-cli
  jq
  kubectx
  kubeseal
  kubetail
  kustomize
  lavat
  lazydocker
  lazygit
  lazysql
  mas
  mise
  mkcert
  mongodb-community
  moon
  mysql-client@8.4
  neovim
  nkf
  node
  kadoppe/tap/pefleet
  postgresql
  ripgrep
  skaffold
  starship
  tfenv
  tlrc
  tmux
  tree
  tree-sitter-cli
  uv
  vale
  watch
  wget
  yarn
  yq
  max-sixty/worktrunk/wt
  cloudflare-wrangler
  zoxide
)

echo "Installing binaries..."
brew install ${binaries[@]}

apps=(
  1password
  alacritty
  antinote
  bartender
  bettertouchtool
  boarders
  chatgpt
  claude
  coteditor
  cursor
  conductor
  datagrip
  discord
  figma
  firefox
  font-fira-code-nerd-font
  font-fontawesome
  font-iosevka-nerd-font
  font-noto-sans-cjk-jp
  font-roboto
  font-sf-mono
  font-sf-pro
  font-sketchybar-app-font
  font-udev-gothic
  font-udev-gothic-nf
  google-chrome
  google-cloud-sdk
  ghostty
  herdr-app
  karabiner-elements
  keyboard-cleaner
  kiro
  linear-linear
  messenger
  microsoft-edge
  mos
  neru
  ngrok
  notion
  notion-calendar
  orbstack
  postman
  raycast
  rex-app
  sketchybar
  sf-symbols
  spotify
  steam
  tailscale-app
  typeless
  visual-studio-code
  zoom
)

echo "Installing apps..."
brew install -f --cask --appdir="/Applications" ${apps[@]}

echo "Installing store apps..."
storeapps=(
  1176895641 # Spark - Love your email again
  539883307 # LINE
  803453959 # Slack
  497799835 # XCode
  585829637 # Todoist
)

mas upgrade
mas install ${storeapps[@]}

brew cleanup
