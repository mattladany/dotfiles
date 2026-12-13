#!/usr/bin/env bash

# .bashrc by Matt Ladany

# Only run in interactive shells, so aliases and prompt settings don't leak
# into scripts
case $- in
  *i*) ;;
  *) return ;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=10000
HISTFILESIZE=20000

# Adding colors to ls output (GNU ls, as on Linux and Git Bash, uses
# --color; BSD ls, as on macOS, uses CLICOLOR/LSCOLORS)
if ls --color=auto -d . >/dev/null 2>&1; then
  alias ls='ls --color=auto'
else
  export CLICOLOR=1
  export LSCOLORS=ExFxCxDxBxegedabagacad
fi

################################### Aliases ####################################

# cd mistypes, and multi-back traversals
alias cd..='cd ..'
alias cd.2='cd ../../'
alias cd.3='cd ../../../'
alias cd.4='cd ../../../../'
alias cd.5='cd ../../../../../'

# ls preferences
alias lh='ls -dh .*'
alias la='ls -Ah'
alias lt='ls -ltrh'
alias lla='ls -AlhH'

# -@ (show extended attributes) only exists in macOS's ls
if [ "$(uname -s)" = "Darwin" ]; then
  alias ll='ls -lh@'
else
  alias ll='ls -lh'
fi

# Clear
alias cl='clear'
alias c='clear'

# Dotfile aliases
alias bashrc='vi ~/.bashrc'
alias bashprof='vi ~/.bash_profile'
alias vimrc='vi ~/.vimrc'
alias tconf='vi ~/.tmux.conf'

# Git aliases
alias gpull='git pull'  # pull
alias gitc='git commit' # commit
alias gitaa='git add .' # add all
alias gits='git status' # status
alias gpush='git push'  # push
alias gitac='git add . && git commit' # add all and commit

# Quick way of re-sourcing the .bashrc and .bash_profile files
alias sbash='source ~/.bashrc'
alias sprof='source ~/.bash_profile'

# Unique bash history for tmux panes
if [[ $TMUX_PANE ]]; then
  HISTFILE=$HOME/.bash_history_tmux_${TMUX_PANE:1}
fi

# Command Prompt: [user@host] [~/current/dir]$
# Bash's own \u, \h and \w escapes avoid running whoami and hostname at every
# prompt. Not exported, so other shells don't inherit bash-only escapes.
PS1='[\u@\h] [\w]\$ '
