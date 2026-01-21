function _ask_gum
    set -l question $argv[1]
    set -l options $argv[2..-1]

    # gum choose создает красивый список с выбором стрелками
    set -l choice (gum choose --header="$question" $options)

    if test $status -eq 0
        echo $choice
    end
end
