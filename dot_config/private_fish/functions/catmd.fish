function catmd -d "Print files in markdown format"
    if test (count $argv) -eq 0
        echo "Usage: catmd <file1> [file2 ...]"
        return 1
    end

    for file in $argv
        if test -f "$file"
            echo $file
            echo '```'
            cat "$file"
            echo '```'
            echo
            echo
        else
            echo "$file (not found or not a regular file)" >&2
        end
    end
end
