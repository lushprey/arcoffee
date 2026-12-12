PACKAGES=(omarchy-nvim neovim)

for pkg in "${PACKAGES[@]}"; do
  if pacman -Qi "$pkg" &>/dev/null; then
    echo "Removing $pkg..."
    sudo pacman -Rns --noconfirm "$pkg"
  else
    echo "$pkg is not installed, skipping."
  fi
done
