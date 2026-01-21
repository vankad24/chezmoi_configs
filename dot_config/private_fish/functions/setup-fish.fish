function setup-fish -d "Setting up fish shell"

    _confirm_run "Сделать Fish оболочкой по умолчанию?" "chsh -s (which fish)"

    _confirm_run "Установить менеджер плагинов Fisher?" "curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher"

end

