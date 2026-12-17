function ssh-sock --description 'Switch between macOS, PIV, and 1Password SSH agent sockets'
    # Keep these lists in the same order when adding a named socket.
    set -l names piv pivr 1pw
    set -l sockets /Users/pmooney/.ssh/pivy-agent.sock /Users/pmooney/.ssh/pivy-railway.sock "$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
    set -l labels PIV 'PIV Railway' 1Password
    set -l macos_only 1pw
    set -l is_darwin (test (uname) = Darwin; and echo true; or echo false)
    set -l action status
    if set -q argv[1]
        set action $argv[1]
    end
    if test (count $argv) -gt 1
        set action invalid
    end
    if not $is_darwin; and contains -- "$action" mac $macos_only
        printf 'ssh-sock: mac and 1pw are only available on macOS\n' >&2
        return 1
    end

    switch $action
        case status
            set -l current "$SSH_AUTH_SOCK"
            if test -z "$current"
                set current unset
            end
            printf 'Current: %s\n' "$current"
            if $is_darwin
                set -l saved "$__ssh_sock_macos"
                if test -z "$saved"
                    set saved none
                end
                printf 'Saved macOS: %s\n' "$saved"
            end
        case mac
            for candidate in $__ssh_sock_macos (command launchctl getenv SSH_AUTH_SOCK 2>/dev/null) $SSH_AUTH_SOCK
                if not contains -- "$candidate" $sockets; and test -S "$candidate"
                    set -U __ssh_sock_macos "$candidate"
                    set -gx SSH_AUTH_SOCK "$candidate"
                    printf 'Using macOS socket: %s\n' "$SSH_AUTH_SOCK"
                    return 0
                end
            end
            printf 'ssh-sock: no valid macOS socket is available\n' >&2
            return 1
        case '*'
            set -l index (contains -i -- "$action" $names)
            if test -z "$index"
                printf 'Usage: ssh-sock [status|%s|mac]\n' (string join '|' $names)
                if not contains -- "$action" -h --help help
                    return 2
                end
                return 0
            end
            set -l target "$sockets[$index]"
            set -l label "$labels[$index]"
            if not test -S "$target"
                printf 'ssh-sock: %s socket is unavailable: %s\n' "$label" "$target" >&2
                return 1
            end
            if $is_darwin; and not contains -- "$SSH_AUTH_SOCK" $sockets; and test -S "$SSH_AUTH_SOCK"
                set -U __ssh_sock_macos "$SSH_AUTH_SOCK"
            end
            set -gx SSH_AUTH_SOCK "$target"
            printf 'Using %s socket: %s\n' "$label" "$SSH_AUTH_SOCK"
    end
end
