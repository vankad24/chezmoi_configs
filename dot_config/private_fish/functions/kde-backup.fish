function kde-backup
    while true
        if test $n -eq 0
            set target $base
        else
            set target "$base$n"
        end

        if not test -e $target
            break
        end

        set n (math $n + 1)
    end

    # Проверяем доступ на запись в папку назначения
    set destdir (dirname $target)
    if test -w $destdir
        cp $file $target
    else
        echo "No write permission to $destdir, using sudo..."
        sudo cp $file $target
    end

    if test $status -eq 0
        echo "Saved as $target"
    end
end
