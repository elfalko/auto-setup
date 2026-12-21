#!/bin/bash

if [ -f /usr/bin/startplasma-wayland ]; then
  alias fkde="/usr/lib/plasma-dbus-run-session-if-needed /usr/bin/startplasma-wayland"
fi
