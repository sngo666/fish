function win2cyg --description "Converts a Windows absolute path to a Cygwin /cygdrive path."
    # Check if an argument was provided
    if test -z "$argv[1]"
        echo "Usage: win2cyg <windows_path>" >&2
        return 1
    end

    set -l input_path $argv[1]

    # 1. If it's already in the desired format, do nothing.
    if string match -q -i "/cygdrive/*" -- "$input_path"
        echo "$input_path"
        return 0
    end

    # 2. Use a regular expression to parse the Windows path.
    # The backslash in '[/\\\\]' is double-escaped to be treated literally.
    set -l parts (string match -i -r '^([a-zA-Z]):[/\\\\]?(.*)' -- "$input_path")

    # 3. If it doesn't match, it's not a path we can convert.
    if test $status -ne 0
        # If the regex fails to compile or match, return the original input.
        echo "$input_path"
        return 1
    end

    # 4. Extract and clean up the captured parts.
    set -l drive_letter (string lower -- "$parts[2]")
    set -l rest_of_path (string replace -a '\\' '/' -- "$parts[3]")

    # 5. Assemble the final path.
    set -l result "/cygdrive/$drive_letter"

    # 6. Append the rest of the path, ensuring no double slashes.
    if test -n "$rest_of_path"
        set rest_of_path (string trim -l -c '/' -- $rest_of_path)
        set result "$result/$rest_of_path"
    end

    echo "$result"
end