#!/bin/bash

if [ -x "$(command -v docker)" ]; then
  alias dps="docker ps"
  alias drm="docker rm -f"
  alias de="docker exec"

  # gets ID of last docker container
  function dcl() {
    docker ps --last=1 --quiet;
  }

  # rms the last docker container
  dkl() {
    docker rm -f $(dcl);
  }
  # execs the last docker container
  del() {
    docker exec $(dcl);
  }
fi

