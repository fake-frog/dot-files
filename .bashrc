# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc



parse_git_branch() {
  br=$(git branch --show-current 2>/dev/null)
  [ -n "$br" ] && echo " ($br)"
}

PS1='\[\033[35m\]| \[\033[00m\]\[\033[03m\]\w\[\033[00m\]\[\033[90m\]$(parse_git_branch)\[\033[00m\] \[\033[35m\]->\[\033[00m\] \[\033[35m\]'
PS0='\[\033[00m\]'

eval "$(fzf --bash)"
eval "$(zoxide init bash)"

alias e="emacs -nw"
alias cgr="cargo run"
alias cgb="cargo build"
alias cgc="cargo check"
. "$HOME/.cargo/env"


