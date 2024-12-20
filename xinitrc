#!/bin/sh

userresources=$HOME/.Xresources
usermodmap=$HOME/.Xmodmap
sysresources=/etc/X11/xinit/.Xresources
sysmodmap=/etc/X11/xinit/.Xmodmap

# merge in defaults and keymaps

if [ -f $sysresources ]; then
        xrdb -merge $sysresources
fi

if [ -f $sysmodmap ]; then
        xmodmap $sysmodmap
fi

if [ -f "$userresources" ]; then
        xrdb -merge "$userresources"
fi

if [ -f "$usermodmap" ]; then
        xmodmap "$usermodmap"
fi

# start some nice programs

if [ -d /etc/X11/xinit/xinitrc.d ] ; then
        for f in /etc/X11/xinit/xinitrc.d/?*.sh ; do
                [ -x "$f" ] && . "$f"
        done
        unset f
fi

# ==========================================
# USER

usage(){
        echo "Options: i3, i3wm, dwm, left, leftwm, kde, plasma"
        return
}

session=${1:-i3wm}

case $session in
        i3 | i3wm)
                exec i3
                ;;
        dwm)
                while true; do
                        xsetroot -name " \
                                $(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{ gsub("^0|[.]", "", $2); print $0"%" }') | \
                                Bri: $(brightnessctl info | grep "Current brightness" | awk '{ gsub(/[()]/, "", $4); print $4 }') | \
                                Disk: $(df -h | grep '/dev/nvme0n1p2' | awk '{print $4}') | \
                                Cpu: $(uptime | awk 'BEGIN { FS = ": " }; {gsub(/,/, "", $2); print $2}') | \
                                Mem: $(free -m | grep '^Mem' | awk '{print $3" Mb"}') | \
                                Bat: $(cat /sys/class/power_supply/BAT0/capacity)% | \
                                $( date +"%F %R" ) "

                        sleep 10s
                done &>/dev/null &

                exec dwm
                ;;
        left | leftwm)
                exec leftwm
                ;;
        kde | plasma)
                export DESKTOP_SESSION=plasma
                exec startplasma-x11
                ;;
        *)
                echo "Unknown option"
                usage >&2
                exit 1
                ;;
esac
