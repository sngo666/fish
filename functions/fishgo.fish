# ~/.config/fish/functions/fishgo.fish

function fishgo --description "Quickly jump to saved directory aliases"
  
    argparse 'a/add' 'r/remove' 'l/list' 'h/help' -- $argv
    set -q argv[1]; or set argv '---'

    # --add: Add or update an alias
    if set -q _flag_add
        if test (count $argv) -lt 1
            echo "Error: '--add' requires an alias argument." >&2
            return 1
        end
        set -l alias_name $argv[1]
        set -l target_path (win2cyg $argv[2])
        if test -z "$target_path"; set target_path (pwd); end

        if not test -d "$target_path"
            echo "Error: Path '$target_path' does not exist or is not a directory." >&2
            return 1
        end

        set -l index (contains -i -- $alias_name $go_aliases)
        if test $status -eq 0
            set -U go_paths[$index] $target_path
            echo "Updated alias '$alias_name' -> '$target_path'"
        else
            set -Ua go_aliases $alias_name
            set -Ua go_paths $target_path
            echo "Added alias '$alias_name' -> '$target_path'"
        end
        return 0
    end

    # --remove: Remove an alias
    if set -q _flag_remove
        if test (count $argv) -ne 1; echo "Error: '--remove' requires a single alias argument." >&2; return 1; end
        set -l alias_name $argv[1]
        set -l index (contains -i -- $alias_name $go_aliases)
        if test $status -eq 0
            set -Ue go_aliases[$index]; set -Ue go_paths[$index]
            echo "Deleted alias '$alias_name'"
        else
            echo "Error: Alias '$alias_name' not found." >&2
            return 1
        end
        return 0
    end

    # --list: List all aliases
    if set -q _flag_list
        if test (count $go_aliases) -eq 0
            echo "No directory aliases saved. Use 'fishgo --add <alias>' to add one."
            return 0
        end
        echo "Saved directory aliases:"
        for i in (seq (count $go_aliases)); printf "  %-20s -> %s\n" $go_aliases[$i] $go_paths[$i]; end
        return 0
    end

    # --help: Display help message
    if set -q _flag_help; or test $argv[1] = "---"
        echo "fishgo - A tool for directory aliasing and quick navigation"
        echo "USAGE: fishgo <alias> | --add <alias> [path] | --remove <alias> | --list | --help"
        return 0
    end

    # Default action: jump to directory
    set -l alias_to_go $argv[1]
    set -l index (contains -i -- $alias_to_go $go_aliases)

    if test $status -eq 0
        set -l target_path $go_paths[$index]

        if test -d "$target_path"
            # The one and only command needed.
            # It works for Linux, macOS, and POSIX environments like Cygwin.
            cd "$target_path"
        else
            echo "Error: Target path '$target_path' no longer exists." >&2
            echo "You can remove it with 'fishgo --remove $alias_to_go'."
            return 1
        end
    else
        echo "Error: Alias '$alias_to_go' not found." >&2
        return 1
    end
end