function setup-apt-mirror -d "Setting up apt mirrors like archive.ubuntu.com"

    # настройка зеркала
    backup /etc/apt/sources.list
    sudo sed -i 's|http://archive.ubuntu.com/ubuntu/|http://mirror.yandex.ru/ubuntu/|g' /etc/apt/sources.list
    sudo sed -i 's|http://security.ubuntu.com/ubuntu|http://mirror.yandex.ru/ubuntu|g' /etc/apt/sources.list

end

