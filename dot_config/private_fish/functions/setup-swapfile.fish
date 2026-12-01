function setup-swapfile -d "Set swapfile size"

	set default_size "16G"
	set swapsize ""
    set swapsize (_confirm_run "Установить для swapfile размер $default_size?" "echo $default_size")

    if test -z "$swapsize"
        read -P "Введите размер swapfile: " swapsize
        if test -z "$swapsize"
            echo "Cancelled."
            return 1
        end
    end
    echo "Выбран размер $swapsize"

	sudo swapoff /swapfile 2>/dev/null
	sudo rm -f /swapfile
	sudo fallocate -l $swapsize /swapfile
	# Если fallocate не работает:
	# sudo dd if=/dev/zero of=/swapfile bs=1M count=16384
	sudo chmod 600 /swapfile
	sudo mkswap /swapfile
	sudo swapon /swapfile

	# Добавляем в автозагрузку, если записи ещё нет
	if not grep -qE '^[[:space:]]*/swapfile[[:space:]]' /etc/fstab
	    echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
	end


    free -h
    echo "Размер swapfile изменён на $swapsize"
end

