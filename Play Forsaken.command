#!/bin/sh
cd "$(dirname "$0")" || exit 1
exec open -n "$HOME/Software/pico-8/PICO-8.app" --args -windowed 1 -run "$PWD/forsaken.p8"
