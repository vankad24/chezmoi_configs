function uninstallp -d "Fully uninstall apt package"
    if test (count $argv) -eq 0
        echo "Usage: uninstall <package_names>"
        return 1
    end

    switch $PACKAGE_MANAGER
        case apt
            for pkg in $argv
                echo "Removing package: $pkg"
                sudo apt purge -y $pkg
                sudo apt autoremove --purge -y $pkg
            end
            sudo apt clean
        case pacman
            sudo pacman -Rns $argv
            sudo pacman -Sc
        case apk
            sudo apk del --purge $argv
        case '*'
            _error_package_manager_var_not_set
            return 1
    end

end

