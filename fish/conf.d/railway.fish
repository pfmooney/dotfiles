fish_add_path --global --move --path "$HOME/.raildev" "$HOME/.local/bin"
fish_add_path --global --move --path "$HOME/.railway/bin" "$HOME/.local/bin"

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

~/.local/bin/mise activate fish | source

if not set -q BASH_ENV; or test "$BASH_ENV" != ~/.config/mise/raildev.bash;
    set -gx RAILDEV_ORIGINAL_BASH_ENV "$BASH_ENV";
    set -gx BASH_ENV ~/.config/mise/raildev.bash;
end
