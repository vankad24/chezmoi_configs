function _confirm_run
# для автоматического подтверждения
#     set auto_confirm y

    set -l question $argv[1]
    set -l command $argv[2]

    # -l (local) — локальная переменная
    # -P (prompt) — задает текст вопроса
    set -l prompt "$question (y/n) [n]: "

    switch $auto_confirm
        case y Y д 1
            set confirm y
        case '*'
            read -P $prompt confirm
    end

    switch $confirm
        case y Y д
            eval $command
        case '*'
            echo "Cancelled." >&2
            return 1
    end
end
