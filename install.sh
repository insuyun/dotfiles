#!/usr/bin/env bash

set -euo pipefail

run_as_root() {
  if [[ "$EUID" -eq 0 ]]; then
    "$@"
  else
    sudo "$@"
  fi
}

if [[ "$(uname)" = 'Linux' ]]; then
  run_as_root apt-get -o Acquire::Retries=5 update
  run_as_root env DEBIAN_FRONTEND=noninteractive apt-get -o Acquire::Retries=5 install -y \
    build-essential \
    ca-certificates \
    cmake \
    curl \
    git \
    zsh \
    autojump \
    gdb \
    gdbserver \
    hashcat \
    libc6-dbg \
    libffi-dev \
    libssl-dev \
    sqlmap \
    python3 \
    python3-dev \
    python3-setuptools \
    python3-venv
  run_as_root chsh -s "$(command -v zsh)" "${SUDO_USER:-${USER:-$(id -un)}}"
elif [[ "$(uname)" = 'Darwin' ]]; then
  echo "TODO: Support Mac OS"
fi
