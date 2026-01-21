function upgradep -d "Update and upgrade packages"
    switch $PACKAGE_MANAGER
        case apt
            sudo apt update && sudo apt full-upgrade
        case pacman
            sudo pacman -Syu
        case '*'
            _error_package_manager_var_not_set
            return 1
    end

    if type -q install-release
       install-release me
       install-release upgrade
    end

end

