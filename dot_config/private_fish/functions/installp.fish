function installp -d "Install packages"
     if test (count $argv) -eq 0
        echo "Usage: install <package_names>"
        return 1
    end

    switch $PACKAGE_MANAGER
        case apt
            sudo apt install $argv
        case pacman
            sudo pacman -Syu --needed $argv
        case apk
            sudo apk add $argv
        case '*'
            _error_package_manager_var_not_set
            return 1
    end
end

