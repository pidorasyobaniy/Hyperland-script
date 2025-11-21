#!/bin/bash
# =========================
# Установка Hyprland с полной конфигурацией для двух мониторов
# =========================

echo "Обновление системы..."
sudo pacman -Syu --noconfirm

echo "Установка основных зависимостей..."
sudo pacman -S --noconfirm wayland wayland-protocols wlroots xorg-xwayland \
mesa vulkan-icd-loader vulkan-tools libva lib32-mesa lib32-vulkan-intel \
xdg-desktop-portal-hyprland pipewire pipewire-pulse pipewire-alsa pipewire-jack \
networkmanager network-manager-applet polkit-kde-agent

echo "Установка терминалов и лаунчеров..."
sudo pacman -S --noconfirm kitty alacritty rofi

echo "Установка блокировки экрана, idle и фоновых сервисов..."
sudo pacman -S --noconfirm swaylock swayidle picom hyprpaper

echo "Установка медиа и звука..."
sudo pacman -S --noconfirm pavucontrol ffmpeg gst-libav gst-plugins-good \
gst-plugins-bad gst-plugins-ugly gst-plugins-base vlc mpv

echo "Установка браузеров, VPN и мессенджеров..."
sudo pacman -S --noconfirm brave protonvpn-cli signal-desktop telegram-desktop discord

echo "Установка игровых клиентов и совместимости с Windows..."
sudo pacman -S --noconfirm steam wine lutris winetricks gamemode heroiclite-bin

echo "Установка Hyprland Nightly через AUR..."
yay -S --noconfirm hyprland-git

# === Создание файла сессии ===
echo "Создание сессии для дисплейного менеджера..."
sudo tee /usr/share/wayland-sessions/hyprland.desktop > /dev/null <<EOL
[Desktop Entry]
Name=Hyperland
Comment=Hyprland Wayland Session
Exec=Hyprland
Type=Application
DesktopNames=Hyprland
EOL

# === Создание папки конфигурации и конфига ===
echo "Создание конфигурации Hyprland..."
mkdir -p ~/.config/hypr

tee ~/.config/hypr/hyprland.conf > /dev/null <<EOL
# =====================
# Hyprland конфиг под двух мониторов и игры
# =====================

# Мониторы
monitor=eDP-1, 1920x1080@60, 0,0
monitor=HDMI-A-1, 1920x1080@144, 1920,0

# Общие настройки
general {
    focus_follows_mouse=yes
    border_size=2
    gaps_in=10
    gaps_out=10
    animation_speed=0.2
    workspaces=5
    wm_name=Hyprland
}

# Горячие клавиши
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

# Цвета окон (темная тема)
colors {
    active_border=0xFF00FF
    inactive_border=0x444444
    background=0x111111
    foreground=0xFFFFFF
}

# Прозрачность и тени
decoration {
    blur=10
    shadow=yes
    shadow_radius=12
    shadow_opacity=0.35
}

# Автостарт приложений
exec-once=nm-applet
exec-once=pipewire
exec-once=pipewire-pulse
exec-once=picom
exec-once=hyprpaper --wallpaper ~/Pictures/wallpapers/ --mode dynamic
exec-once=protonvpn c --fastest
exec-once=brave
exec-once=discord
exec-once=signal-desktop
exec-once=telegram-desktop

# Поведение окон
windowrules {
    new_window_center=yes
    floating_apps=discord,telegram-desktop,signal-desktop
}

# Игровая оптимизация
exec-once=gamemoderun
exec-once=winetricks settings fontsmooth=rgb
EOL

echo "Установка и конфигурация Hyperland завершены!"
echo "Перезагрузи систему и выбери сессию Hyprland в дисплейном менеджере."
