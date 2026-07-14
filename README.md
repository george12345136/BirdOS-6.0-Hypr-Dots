# BirdOS-6.0-Hypr-Dots

HAPPY UPDATE: 6.1 is coming i will not close it, tho i will focus in birdDots, i will re make this repo!

WARNING: Saturday, July 4, 2026 FROM TODAY THIS REPOSITORY IS CLOSED AND WONT BE UPDATED, THE WEBSITE USED
AI SO I AM CLOSING THE WEBSITE AND MAKING A NEW ONE WITHOUT AI, IF ANYONE WANT, TO FORK IT AND FIX IT, ADD ALSO SUPPORT FOR LUA AS I DO NOT!!!

Info: Wednesday, July 8, 2026: I forgot to say that the script (install.sh) does not exist anymore and i do not reccomend installing it, i am creating a new one called birdDots, also this setup is ugly and half broken, i do reccomend to use it for 
the scripts in the dotfiles, is very messy itself and i would like than is end of an era for this setup, back then the hype i had for this setup was 101, but now is trash, however if you like it, i would reccomend making a fork of it in .lua and fix it

Good luck


Website: https://george12345136.github.io/BirdOS-Website/

Install BirdOS(On website): https://george12345136.github.io/BirdOS-Website/download.html

This is an manual install of BirdOS 6.0:

NOTE: Manual install is not recommend anymore, as we have made an installer script, if we ever stop posting manual install, will be manual install from community(from Reddit and Discord)

NOTE from BirdOS 5.0: (other things)THIS IS A MANUAL INSTALL, DONT MESS UP!

Prepare: See how to install Arch Linux on https://george12345136.github.io/BirdOS-Website/download.html

Packages to install: 


    sudo pacman -S firefox kitty hyprland fastfetch pavucontrol swaync hyprlock waybar htop rofi git thunar swww papirus-icon-theme hyprshot playerctk nwg-look power-profiles-daemon

Copy the BirdOS 6.0 Git:

cd ~/.config
git clone https://github.com/george12345136/BirdOS-6.0-Hypr-Dots.git

Now open the folder BirdOS-6.0-Hypr-Dots(from terminal: cd BirdOS-6.0-Hypr-Dots) and move any folder than is called: waybar, swaync, hypr, wlogout, rofi, kitty, fastfetch to ~/.config, now for the folder Google_Sans_Flex to ~/.local/share/fonts (Note: is the fonts folder does not exist, create one, if you are on the terminal run mkdir fonts), after you move the folder Google_Sans_Flex, now the fonts will load, then on your terminal run: fc-cache -fv so will load the Google Font

Enable Power Profiles Daemon: 


    sudo systemctl enable --now power-profiles-daemon.service

Setting the theme up: 

    git clone --depth 1 https://github.com/vinceliuice/Colloid-gtk-theme.git /tmp/colloid-install

    cd /tmp/colloid-install

    ./install.sh

And wait until the script is done

Install Yay: 

    git clone https://aur.archlinux.org/yay.git
    cd yay
    makepkg -si

After it done, install those packages:

    yay -S wlogout
    yay -S nerd-fonts
    yay -S apple_cursor

Now, is done, simply log out and select Hyprland from your Login Screen
