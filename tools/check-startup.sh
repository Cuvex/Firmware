#!/bin/sh
# Compile the production startup vector table for the STM32U5A9 Cortex-M33.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
output=$(mktemp -d)
trap 'rm -rf "$output"' EXIT
clang --target=arm-none-eabi -mcpu=cortex-m33 -mthumb -c \
  "$root/Core/Startup/startup_stm32u5a9vjtxq.s" -o "$output/startup.o"
description=$(file -b "$output/startup.o")
case "$description" in
  *ELF*relocatable*ARM*) printf '%s\n' "$description" ;;
  *) printf 'Unexpected startup object: %s\n' "$description" >&2; exit 1 ;;
esac
