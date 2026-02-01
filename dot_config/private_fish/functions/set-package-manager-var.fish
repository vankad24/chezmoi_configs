function set-package-manager-var -d "Set PACKAGE_MANAGER variable for using in 'upgradep', 'installp', 'uninstallp' functions"

    if command -v apt >/dev/null
        set auto_detect apt
    else if command -v dnf >/dev/null
        set auto_detect dnf
    else if command -v yum >/dev/null
        set auto_detect yum
    else if command -v pacman >/dev/null
        set auto_detect pacman
    else if command -v zypper >/dev/null
        set auto_detect zypper
    else if command -v apk >/dev/null
        set auto_detect apk
    else
        set auto_detect unknown
    end

    set selected ""
    set selected (_confirm_run "Установить пакетный менеджер как '$auto_detect'?" "echo $auto_detect")

    if test -z "$selected"
        set selected (_ask_choice "Выберите пакетный менеджер" apt dnf yum pacman zypper apk unknown)
        if test -z "$selected"
            echo "Cancelled."
            return 1
        end
    end

    set -Ux PACKAGE_MANAGER $selected
    echo "Установлен пакетный менеджер $selected"
end

