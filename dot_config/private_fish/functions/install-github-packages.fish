function install-github-packages -d "Install my favorite packages from github releases"
    if not type -q install-release
        echo Установите install-release
        return 1
    end

#     install-release get https://github.com/fastfetch-cli/fastfetch
    echo "В разработке :)"


end

