function print-myimg -d "Print my console images"
     if test (count $argv) -ne 1
        echo "Usage: print-myimg <file-name>"
        return 1
    end

    set -l folder (realpath ~/.config/fish/myfiles/)

    set file "$folder/$argv[1]"
    if not test -f "$file"
        echo "File '$file' not found"
        return 1
    end

    cat $file

end

