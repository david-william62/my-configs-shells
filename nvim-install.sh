#!/bin/bash

# Color codes for pretty printing
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Starting Automated Neovim + LazyVim Installer...${NC}"

# --- Step 1: Install Dependencies & Neovim ---
echo -e "${GREEN}==> Installing Dependencies and Neovim...${NC}"

if [ -f /etc/arch-release ]; then
  # Arch/Manjaro: Repos are bleeding edge, so we use pacman
  echo "Arch-based system detected."
  sudo pacman -Syu --noconfirm neovim git base-devel ripgrep fd unzip npm

elif [ -f /etc/debian_version ]; then
  # Debian/Ubuntu: Repos are often old, so we fetch the AppImage for Neovim
  echo "Debian/Ubuntu-based system detected."
  sudo apt update && sudo apt install -y git build-essential ripgrep fd-find unzip npm curl

  echo "Downloading latest Neovim AppImage..."
  curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim.appimage
  chmod u+x nvim.appimage

  # Move to /usr/local/bin so it can be run globally
  sudo mv nvim.appimage /usr/local/bin/nvim

elif [ -f /etc/fedora-release ]; then
  # Fedora
  echo "Fedora detected."
  sudo dnf install -y neovim git make gcc ripgrep fd-find unzip npm
else
  echo "OS not automatically detected. Please ensure you have Neovim, git, ripgrep, and a C compiler installed."
fi

# --- Step 2: Backup Existing Config ---
if [ -d "$HOME/.config/nvim" ]; then
  echo -e "${GREEN}==> Backing up existing Neovim configuration...${NC}"
  mv "$HOME/.config/nvim" "$HOME/.config/nvim.bak.$(date +%Y%m%d_%H%M%S)"
  echo "Backup created at ~/.config/nvim.bak.<timestamp>"
fi

# Clean up share/state folders to ensure a clean install
rm -rf "$HOME/.local/share/nvim"
rm -rf "$HOME/.local/state/nvim"
rm -rf "$HOME/.cache/nvim"

# --- Step 3: Install LazyVim ---
echo -e "${GREEN}==> Cloning LazyVim Starter...${NC}"
git clone https://github.com/LazyVim/starter "$HOME/.config/nvim"

# Remove the .git folder so you can make it your own repo later
rm -rf "$HOME/.config/nvim/.git"

echo -e "${BLUE}-------------------------------------------------------------${NC}"
echo -e "${GREEN}Success! Neovim and LazyVim have been installed.${NC}"
echo -e "${BLUE}-------------------------------------------------------------${NC}"
echo "Recommended: Install a 'Nerd Font' (like JetBrainsMono Nerd Font) in your terminal for icons to appear correctly."
echo "Type 'nvim' to start."
