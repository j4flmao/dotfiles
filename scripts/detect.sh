#!/usr/bin/env bash

case "$(uname -s)" in
  Linux*)
    OS="linux"
    if [ -f /etc/os-release ]; then
      . /etc/os-release
      DISTRO="$ID"
    fi
    ;;
  Darwin*) OS="macos" ;;
  *)       OS="unknown" ;;
esac

ARCH="$(uname -m)"
case "$ARCH" in
  x86_64)  ARCH="x86_64" ;;
  aarch64|arm64) ARCH="arm64" ;;
esac

export OS ARCH DISTRO
