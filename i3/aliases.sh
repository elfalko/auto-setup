#!/bin/bash
if [ -f /bin/i3 ]; then
    alias i3c="$EDITOR ~/.config/i3/config"
    alias fi3="exec startx $(which i3) -c $FAUTOSETUP/i3/config -- vt$XDG_VTNR"
fi
