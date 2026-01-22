function install-all -d "Install all packages"
    echo "Fish install-all: начинаю полную настройку"

    mkdir -p ~/programs ~/projects

    _confirm_run "Настроить fish?" "setup-fish"

    _confirm_run "Выбрать пакетный менеджер?" "set-package-manager-var"

    _confirm_run "Обновить пакеты?" "upgrade"

    _confirm_run "Установить избранные пакеты?" "install-default-packages"

    _confirm_run "Установить избранные пакеты c GitHub releases?" "install-github-packages"

    _confirm_run "Установить desktop утилиты?" "install-default-desktop-apps"

#     _confirm_run "Установить серверные утилиты?" "install-default-server-packages"

    echo Установка закончена. Рекоммендуется перезагрузить компьютер.
end

