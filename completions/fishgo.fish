function __fish_complete_fishgo_final
    set -l tokens (commandline -opc)
    set -l current_token (commandline -ct)
    set -l preceding_text (commandline -pb)

    if __fish_seen_subcommand_from --list --add --help; return; end

    if string match -q -- '-*' "$current_token"
        echo --list\t'List all saved aliases'
        echo --add\t'Add or update an alias'
        echo --remove\t'Remove an alias'
        echo --help\t'Display help message'
        return
    end

    if test "$preceding_text" = "fishgo "
        if set -q go_aliases[1]
            for i in (seq (count $go_aliases))
                printf '%s\t%s\n' "$go_aliases[$i]" "$go_paths[$i]"
            end
        end
        return
    else if test "$preceding_text" = "fishgo --remove "
        if set -q go_aliases[1]
            for i in (seq (count $go_aliases))
                set -l line (printf '%s\t%s' "$go_aliases[$i]" "$go_paths[$i]")
                echo "$line"
            end
        end
    end
end

complete -c fishgo -f -x -a '(__fish_complete_fishgo_final)'



