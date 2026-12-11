if [ -f /etc/profile ]; then
  . /etc/profile
fi

test -f "${HOME}/.bashrc" && source "${HOME}/.bashrc"


# test -e "${HOME}/.iterm2_shell_integration.bash" && source "${HOME}/.iterm2_shell_integration.bash" || true


complete -C /opt/homebrew/bin/tk tk


# bun
export BUN_INSTALL="$HOME/.bun"
export PATH=$PATH:"$BUN_INSTALL/bin"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/dueberb/.lmstudio/bin"
# End of LM Studio CLI section

