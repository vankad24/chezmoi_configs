function _ask_fzf
    set -l question $argv[1]
    set -l options $argv[2..-1]

    # printf выводит элементы списка по одному на строку
    # fzf открывает интерактивное меню
    set -l choice (printf "%s\n" $options | fzf --header="$question" --height=10% --layout=reverse --border)

    if test -n "$choice"
        echo $choice
    else
        echo "Отменено" >&2
        return 1
    end
end
