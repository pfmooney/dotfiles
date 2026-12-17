complete -c ssh-sock -f
complete -c ssh-sock -n 'not __fish_seen_subcommand_from status piv pivr 1pw mac' -a status -d 'Show current and saved sockets'
complete -c ssh-sock -n 'not __fish_seen_subcommand_from status piv pivr 1pw mac' -a piv -d 'Use the PIV socket'
complete -c ssh-sock -n 'not __fish_seen_subcommand_from status piv pivr 1pw mac' -a pivr -d 'Use the PIV Railway socket'
complete -c ssh-sock -n 'not __fish_seen_subcommand_from status piv pivr 1pw mac' -a 1pw -d 'Use the 1Password socket'
complete -c ssh-sock -n 'not __fish_seen_subcommand_from status piv pivr 1pw mac' -a mac -d 'Use the macOS socket'
