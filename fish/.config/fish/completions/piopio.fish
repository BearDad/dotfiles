# Env names from the platformio.ini in the current directory
complete -c piopio -f -n 'test (count (commandline -opc)) -eq 1' \
    -a '(string match -rg "^\[env:([^\]]+)\]" < platformio.ini 2>/dev/null)'
