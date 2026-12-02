function install-all -d "Install all packages"
    echo "Fish install-all: начинаю полную настройку"

    mkdir -p ~/programs ~/projects

    _confirm_run "Настроить fish?" "setup-fish"

    _confirm_run "Настроить swapfile?" "setup-swapfile"

    _confirm_run "Настроить cron?" "setup-cron"

    _confirm_run "Выбрать пакетный менеджер?" "set-package-manager-var"

    if test "$PACKAGE_MANAGER" = "apt"
        _confirm_run "Настроить зеркала для apt?" "setup-apt-mirror"
    end

    _confirm_run "Установить избранные пакеты?" "install-default-packages"

    _confirm_run "Установить избранные пакеты c GitHub releases?" "install-github-packages"

    _confirm_run "Установить desktop утилиты?" "install-default-desktop-apps"

#     _confirm_run "Установить серверные утилиты?" "install-default-server-packages"

    echo Настройка завершена. Рекомендуется перезагрузить компьютер.
end

