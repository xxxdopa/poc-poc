#!/bin/bash
# Opens calculator
case "$(uname -s)" in
    Linux*) gnome-calculator & ;;
    Darwin*) open -a Calculator & ;;
    CYGWIN*|MINGW*|MSYS*) calc.exe & ;;
esac
