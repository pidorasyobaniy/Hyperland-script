#!/bin/bash

set -e  # Выход при любой ошибке

# =========================
# Надежная установка Hyprland для Arch Linux
# =========================

echo "1️⃣ Обновление системы..."
sudo pacman -Syu --noconfirm

echo "2️⃣ Установка yay (если нет)..."
if ! command -v yay &> /dev/null; then
    sudo pacman -S --needed git base-devel --noconfirm
    git clone https://aur.archlinux.org/yay.git
    cd yay
    makepkg -si --noconfirm
    cd ..
    rm -rf yay
fi

echo "3️⃣ Установка основных пакетов..."
sudo pacman -S --noconfirm wayland wayland-protocols wlroots xorg-xwayland \
mesa vulkan-icd-loader vulkan-tools libva lib32-mesa lib32-vulkan-intel \
xdg-desktop-portal-hyprland pipewire pipewire-pulse pipewire-alsa pipewire-jack \
networkmanager network-manager-applet polkit-kde-agent kitty alacritty rofi \
swaylock swayidle picom hyprpaper pavucontrol ffmpeg gst-libav gst-plugins-good \
gst-plugins-bad gst-plugins-ugly gst-plugins-base vlc mpv \
steam wine lutris winetricks gamemode brave protonvpn-cli signal-desktop \
telegram-desktop discord

echo "4️⃣ Установка Hyprland Nightly из AUR..."
yay -S --noconfirm hyprland-git heroiclite-bin

echo "5️⃣ Создание файла сессии для дисплейного менеджера..."
sudo tee /usr/share/wayland-sessions/hyprland.desktop > /dev/null <<EOL
[Desktop Entry]
Name=Hyperland
Comment=Hyprland Wayland Session
Exec=Hyprland
Type=Application
DesktopNames=Hyprland
EOL

echo "6️⃣ Создание конфигурации Hyprland..."
mkdir -p ~/.config/hypr
mkdir -p ~/Pictures/wallpapers

tee ~/.config/hypr/hyprland.conf > /dev/null <<EOL
# Hyprland конфиг

monitor=eDP-1, 1920x1080@60, 0,0
monitor=HDMI-A-1, 1920x1080@144, 1920,0

general {
    focus_follows_mouse=yes
    border_size=2
    gaps_in=10
    gaps_out=10
    animation_speed=0.2
    workspaces=5
    wm_name=Hyprland
}

bind=SUPER+RETURN, exec, kitty
bind=SUPER+SHIFT+RETURN, exec, alacritty
bind=SUPER+D, exec, rofi -show drun
bind=SUPER+Q, killactive

bind=SUPER+H, focusleft
bind=SUPER+J, focusdown
bind=SUPER+K, focusup
bind=SUPER+L, focusright
bind=SUPER+SHIFT+H, movewindowleft
bind=SUPER+SHIFT+J, movewindowdown
bind=SUPER+SHIFT+K, movewindowup
bind=SUPER+SHIFT+L, movewindowright

bind=SUPER+F, fullscreen

bind=SUPER+1, workspace 1
bind=SUPER+2, workspace 2
bind=SUPER+3, workspace 3
bind=SUPER+4, workspace 4
bind=SUPER+5, workspace 5

colors {
    active_border=0xFF00FF
    inactive_border=0x444444
    background=0x111111
    foreground=0xFFFFFF
}

decoration {
    blur=10
    shadow=yes
    shadow_radius=12
    shadow_opacity=0.35
}

# Автозапуск приложений
exec-once=nm-applet
exec-once=pipewire &
exec-once=pipewire-pulse &
exec-once=picom &
exec-once=hyprpaper --wallpaper ~/Pictures/wallpapers/ --mode dynamic &

# ProtonVPN запускается вручную после авторизации
# exec-once=protonvpn c --fastest

exec-once=brave &
exec-once=discord &
exec-once=signal-desktop &
exec-once=telegram-desktop &

windowrules {
    new_window_center=yes
    floating_apps=discord,telegram-desktop,signal-desktop
}

exec-once=gamemoderun &
exec-once=winetricks settings fontsmooth=rgb &
EOL

echo "✅ Установка и конфигурация Hyprland завершены!"
echo "Перезагрузи систему и выбери сессию Hyprland."
