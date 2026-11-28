
# Official package search
pkg() {
    if [[ "$1" != "search" || $# -ne 1 ]]; then
        print -u2 "Usage: pkg search"
        return 1
    fi

    local query results exit_code

    read "query?Search official packages: "
    [[ -z "$query" ]] && return 0

    print "\nSearching official packages..."

    results=$(pacman -Ssq "$query" 2>/dev/null)
    exit_code=$?

    if (( exit_code != 0 )); then
        print -u2 "Search failed."
        return "$exit_code"
    elif [[ -z "$results" ]]; then
        print "No packages found."
    else
        print -r -- "$results"
    fi
}

# AUR package search
aur() {
    if [[ "$1" != "search" || $# -ne 1 ]]; then
        print -u2 "Usage: aur search"
        return 1
    fi

    if ! command -v paru >/dev/null 2>&1; then
        print -u2 "Search failed: paru is not installed."
        return 127
    fi

    local query results exit_code

    read "query?Search AUR packages: "
    [[ -z "$query" ]] && return 0

    print "\nSearching AUR packages..."

    results=$(paru -Ssa "$query" 2>/dev/null)
    exit_code=$?

    if (( exit_code != 0 )); then
        print -u2 "Search failed."
        return "$exit_code"
    elif [[ -z "$results" ]]; then
        print "No packages found."
    else
        print -r -- "$results"
    fi
}

