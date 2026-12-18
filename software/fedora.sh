#!/usr/bin/env bash

echo "*** Some dependencies need the administrator password:"
sudo -v

echo "*** Installing dependencies..."


# Replacements for default apps
sudo dnf --assumeyes install kitty


# System tools
sudo dnf --assumeyes install @development-tools
sudo dnf --assumeyes install gcc-g++
sudo dnf --assumeyes install libxcrypt-compat
sudo dnf --assumeyes install nextcloud-client-nautilus
sudo dnf --assumeyes install podman
sudo dnf --assumeyes install podman-compose
sudo dnf --assumeyes install procps-ng
sudo dnf --assumeyes install python3-pip
sudo dnf --assumeyes install stow
sudo dnf --assumeyes install tlp
sudo dnf --assumeyes install tlp-rdw
sudo dnf --assumeyes install ulauncher
sudo dnf --assumeyes install util-linux
sudo dnf --assumeyes install util-linux-user
sudo dnf --assumeyes install wl-clipboard
sudo dnf --assumeyes install zsh


# FZF
# It's so core to various aspects of my workflow that it's good to install natively rather than through Brew
sudo dnf --assumeyes install fzf


# Fonts
sudo dnf --assumeyes install fira-code-fonts
sudo dnf --assumeyes install fontawesome5-fonts-all
sudo dnf --assumeyes install unifont-fonts


# CD ripper
sudo dnf --assumeyes install abcde
sudo dnf --assumeyes install lame
sudo dnf --assumeyes install python3-eyed3
sudo dnf --assumeyes install id3v2
sudo dnf --assumeyes install mkvtoolnix


# Homelab
sudo dnf --assumeyes install ansible
sudo dnf --assumeyes install ansible-lint


# jqno/catapult
sudo dnf --assumeyes install cldr-emoji-annotation
sudo dnf --assumeyes install unicode-emoji
