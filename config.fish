# --- fishgo command setup (FINAL BUILT-IN VERSION) ---

# This setting forces Fish's built-in selection menu to always appear.
# Source all files in the conf.d directory
for file in ~/.config/fish/conf.d/*.fish
    source $file
end

if status is-interactive
    # Commands to run in interactive sessions can go here
end
# --- fishgo command completions (FINAL DIAGNOSTIC TEST) ---

