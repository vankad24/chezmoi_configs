function mytest
#         _confirm_run "yes?" "echo hi"
    set -l question "yes?"
    set -l command "echo hi"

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
            echo "Cancelled."
            return 1
    end

#     read -l -P "Введите: " confirm
#     or begin
#         echo "Empty" # Возвращаем пустую строку
#         return 0
#     end
#     echo "Вы ввели $confirm"
#     switch $confirm
#         case y Y д
#             echo "Ok"
#         case '*'
#             echo "Cancelled."
#             return 1
#     end
end
