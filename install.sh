#!/bin/bash

REPO_URL="https://github.com/george12345136/BirdOS-6.0-Hypr-Dots.git"

echo "------------------------------------------"
echo "    🦅 BirdOS 6.0: Direct Installer 🦅    "
echo "------------------------------------------"


echo "📦 Installing Dependencies..."
sudo pacman -S --needed --noconfirm \
    firefox kitty fastfetch pavucontrol swaync hyprlock \
    waybar htop rofi git thunar swww hyprland \
    papirus-icon-theme hyprshot power-profiles-daemon \
    playerctl nwg-look


cd ~/.config

echo "🌐 Cloning Repo directly to .config..."
git clone "$REPO_URL"

echo "🚚 Moving folders out to .config..."
cd BirdOS-6.0-Hypr-Dots

mkdir -p ~/.local/share/fonts
cp -rf Google_Sans_Flex ~/.local/share/fonts/
fc-cache -fv

cp -rf waybar ../
cp -rf hypr ../
cp -rf swaync ../
cp -rf wlogout ../
cp -rf rofi ../
cp -rf kitty ../
cp -rf fastfetch ../


echo "⚙️ Starting System Services..."
sudo systemctl enable --now power-profiles-daemon.service


echo "🖼️ Setting up Wallpaper..."
swww-daemon &
sleep 3
swww img ~/.config/hypr/Anime Girl reading books.jpg --transition-type simple


cd ..
echo "🧹 Removing the empty Repo folder..."

echo "Theme: Frappe"
echo "Gtk Theme: Colloid"
echo "WM: Hyprland"

echo "⚙️ Setting up the theme"


echo "🎨 Step 4: Installing Colloid GTK Theme..."
git clone --depth 1 https://github.com/vinceliuice/Colloid-gtk-theme.git /tmp/colloid-install
cd /tmp/colloid-install
./install.sh
cd ~/.config

echo "⚙️ Step 6: Installing yay"

git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si

echo "📦 Step 7: Installing yay"

yay -S wlogout
yay -S nerd-fonts
yay -S apple_cursor

echo "⚙️ Step 8:Setting up scripts"

cd
chmod u+x ~/.config/hypr/scripts/themes.sh
chmod u+x ~/.config/hypr/scripts/updates.sh
chmod u+x ~/.config/hypr/scripts/wallpaper-switcher.sh
chmod u+x ~/.config/waybar/scripts/dnd.sh
chmod u+x ~/.config/waybar/scripts/swaync.sh

echo "Scipt Done, Restart your System"
sleep 3
