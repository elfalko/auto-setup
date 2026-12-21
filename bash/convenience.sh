#!/bin/bash

alias cdas="cd $FAUTOSETUP"
alias cdbai="cd $HOME/.bash_individual_aliases"
alias ali="$EDITOR $FAUTOSETUP/bash/bashrc; bash"
# each workplace will have their own stuff, so drop that in here
alias alii="$EDITOR ~/.bash_individual_aliases; bash"


# if just a path is used, cd there
shopt -s autocd
# autocorrect paths
shopt -s cdspell

# herpderp
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."
alias rmrf="rm -rf"


# fancy dmesg
alias fdmesg="dmesg --human --reltime --color --follow --decode"

# fancy cat
function fcat () {
    [ -f /usr/bin/batcat ] && batcat "$@" || cat "$@"
}

alias cdd="cd ~/Downloads"
# fast movement of download files
if [ -f ~/auto-setup/scripts/get_latest_download.sh ]; then
    source ~/auto-setup/scripts/get_latest_download.sh
    alias glf="get_latest_file"
    alias gld="get_latest_download"
    alias glfd="get_latest_firefox_download"
    alias glss="get_latest_screenshot"
fi

alias ffs="/bin/bash $FAUTOSETUP/scripts/foldersizes.sh"

# python
alias p="python3"

# ssh
alias sshc="$EDITOR ~/.ssh/config"
# enable compression
alias scp="scp -C"
# archive mode, verbose, compression, prune empty dirs
alias rs="rsync -avzm --progress"

function lss(){
  ls -lahS $@ | awk '{ $3=substr($3, 1, 12); $4=substr($4, 1, 12); print }'
}
alias lst="ls -lah | awk '{printf \"%-5s %-2s %-3s %-2s %-6s %s %s\\n\", \$5, \$7, \$6, \$8, \$9, \$10, \$11}'"

# devices
alias wlsusb="watch -cd -n 0.5 lsusb"
alias rffree="rfkill list; rfkill unblock all; rfkill list"
alias udevr="sudo udevadm control --reload-rules && sudo udevadm trigger"

# weather
alias wttr="curl v2.wttr.in/munich"

