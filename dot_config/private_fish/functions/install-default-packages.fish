function install-default-packages -d "Install my favorite packages"
    switch $PACKAGE_MANAGER
        case apt
            # настройка зеркала
            backup /etc/apt/sources.list
            sudo sed -i 's|http://archive.ubuntu.com/ubuntu/|http://mirror.yandex.ru/ubuntu/|g' /etc/apt/sources.list
            sudo sed -i 's|http://security.ubuntu.com/ubuntu|http://mirror.yandex.ru/ubuntu|g' /etc/apt/sources.list

            # добавление репозиториев
            #todo fastfetch

            sudo apt update && sudo apt full-upgrade -y
            sudo apt install build-essential net-tools software-properties-common -y
            sudo add-apt-repository -y ppa:fish-shell/release-4
            sudo apt install curl ca-certificates git micro tmux docker.io fish htop ncdu default-jdk python3-pip python3-venv python3-dev pipx lm-sensors sysbench openssh-server sshpass -y
            sudo apt install libxcb-cursor0 libxcb-xinerama0 libnss-resolve -y #for AmneziaVPN
        case pacman
            sudo pacman -Syu
            sudo pacman -S --needed git base-devel && git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si && cd .. && rm -rf yay
            sudo pacman -S --needed tmux micro docker fish python-pip htop fastfetch python-pipx
        case apk
            sudo apk add --no-cache \
                curl ca-certificates git micro tmux \
                docker fish htop ncdu \
                openjdk17 \
                py3-pip py3-virtualenv python3-dev pipx \
                lm_sensors sysbench \
                openssh openssh-server sshpass
        case '*'
            _error_package_manager_var_not_set
            return 1
    end

    set -Ux VISUAL micro
    set -Ux EDITOR micro

    git config --global user.name "Molo4ko"
    git config --global user.email vankad24@mail.ru
    git config --global init.defaultBranch main

    pipx ensurepath
#     pipx install install-release


end

