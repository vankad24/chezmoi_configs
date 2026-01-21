#!/bin/bash

echo Начинаю установку chezmoi

if command -v apt >/dev/null; then

    sudo apt update
    sudo add-apt-repository ppa:fish-shell/release-4
    sudo apt install chezmoi fish

elif command -v dnf >/dev/null; then
    PM=dnf
elif command -v yum >/dev/null; then
    PM=yum
elif command -v pacman >/dev/null; then
    sudo pacman -Syu --needed chezmoi fish
elif command -v zypper >/dev/null; then
    PM=zypper
else
    PM=unknown
fi

echo Устанавливаю конфиги с gitlab
chezmoi init --apply https://gitlab.com/Molo4ko24/my_configs.git

