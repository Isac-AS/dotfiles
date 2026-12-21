if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -g fish_greeting
zoxide init fish | source

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /home/isac/.lmstudio/bin
# End of LM Studio CLI section

