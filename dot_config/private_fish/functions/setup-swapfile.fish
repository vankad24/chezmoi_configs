function setup-swapfile -d "Set swapfile size"

	set default_size "16G"
	set swapsize ""
    set swapsize (_confirm_run "Установить для swapfile размер $default_size?" "echo $default_size")

    if test -z "$swapsize"
        read -l -P "Введите размер swapfile: " swapsize
        if test -z "$swapsize"
            echo "Cancelled."
            return 1
        end
    end



	sudo swapoff /swapfile
	sudo rm /swapfile
	sudo fallocate -l $swapsize /swapfile

	# Если fallocate не работает:
	# sudo dd if=/dev/zero of=/swapfile bs=1M count=16384

	sudo chmod 600 /swapfile
	sudo mkswap /swapfile
	sudo swapon /swapfile

    echo "Размер swapfile изменён на $swapsize"
    free -h
end

