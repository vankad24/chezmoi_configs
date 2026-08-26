#!/bin/bash

echo Начинаю установку chezmoi и fish

if command -v apt >/dev/null; then

    sudo add-apt-repository -y ppa:fish-shell/release-4
    sudo apt update
    sudo apt install fish curl -y

elif command -v dnf >/dev/null; then
    PM=dnf
elif command -v yum >/dev/null; then
    PM=yum
elif command -v pacman >/dev/null; then
    sudo pacman -Syu --needed chezmoi fish curl
elif command -v zypper >/dev/null; then
    PM=zypper
elif command -v apk >/dev/null; then
    sudo apk add chezmoi curl fish
else
    PM=unknown
fi

if ! command -v chezmoi >/dev/null 2>&1; then
    echo Устанавливаю chezmoi с GitHub
    sudo wget https://github.com/twpayne/chezmoi/releases/latest/download/chezmoi-linux-amd64 -O /usr/local/bin/chezmoi
    sudo chmod +x /usr/local/bin/chezmoi
fi

echo Устанавливаю конфиги с репозитория
chezmoi init --apply https://github.com/vankad24/chezmoi_configs.git

