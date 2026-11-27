function lbranch --description 'New branch from the up-to-date default branch; name from the clipboard (Linear: Ctrl+Shift+.) or $argv[1]'
    # lbranch            -> name = clipboard (Linear "Copy git branch name")
    # lbranch fix/foo    -> name = fix/foo
    set -l name $argv[1]
    if test -z "$name"
        set name (wl-paste --no-newline 2>/dev/null | string trim)
    end
    if test -z "$name"; or string match -qr '\s' -- "$name"; or not git check-ref-format --branch "$name" >/dev/null 2>&1
        echo "lbranch: '$name' is not a valid branch name (copy it in Linear with Ctrl+Shift+.)" >&2
        return 1
    end

    # Default branch of origin (main), fallback main
    set -l base (git symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null | string replace 'origin/' '')
    test -n "$base"; or set base main

    git switch $base; and git pull --ff-only; and git switch -c $name
end
