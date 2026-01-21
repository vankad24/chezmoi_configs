function _ask_choice
    set -l question $argv[1]
    set -l options $argv[2..-1]
    set -l count (count $options)

    if test $count -eq 0
        return 1
    end

    while true
        echo $question >&2
        for i in (seq $count)
            echo "$i: $options[$i]" >&2
        end

        # Если read прерван (Ctrl+C), выполнится блок 'or'
        read -l -P "Выберите 1-$count: " choice
        or begin
            echo "" # Возвращаем пустую строку
            return 0
        end

        if string match -qr '^[0-9]+$' -- "$choice"; and test "$choice" -ge 1 -a "$choice" -le "$count"
            echo $options[$choice]
            return 0
        end

        echo -e "Ошибка: введите число от 1 до $count\n" >&2
    end
end
