#!/bin/sh

lock() {
    betterlockscreen -l blur >/dev/null 2>&1 & 
}

if [ -z "$1" ]; then
    options=" Lock\n Logout\n Reboot\n Shutdown"
    
    chosen=$(echo -e "$options" | rofi -dmenu -i \
        -no-filter-mode \
        -theme-str 'inputbar { enabled: false; } listview { lines: 4; }' \
        -p "Power:" -theme ~/.config/rofi/theme.rasi)
    
    
    case "$chosen" in
        *Lock)      "$0" lock ;;
        *Logout)    "$0" logout ;;
        *Reboot)    "$0" reboot ;;
        *Shutdown)  "$0" shutdown ;;
        *)          exit 0 ;;
    esac
    exit 0
fi

case "$1" in
    lock)
        lock
        ;;
    logout)
        i3-msg exit
        ;;
    reboot)
        systemctl reboot
        ;;
    shutdown)
        systemctl poweroff
        ;;
    *)
        echo "Usage: $0 {lock|logout|reboot|shutdown}"
        exit 2
esac