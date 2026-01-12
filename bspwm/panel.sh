#!/bin/sh

FONT="Noto Sans-10"
BAR_HEIGHT=24
BAR_BG="#1d2021"
BAR_FG="#ebdbb2"
SCREEN_WIDTH=$(xdpyinfo | awk '/dimensions:/ {print $2}' | cut -dx -f1)

# FIFO for panel data
PANEL_FIFO="${XDG_RUNTIME_DIR:-/tmp}/bspwm_panel_fifo"

[ -e "$PANEL_FIFO" ] && rm "$PANEL_FIFO"
mkfifo "$PANEL_FIFO"

# bspwm desktop info
bspc subscribe report > "$PANEL_FIFO" &

# system info loop
while :; do
    DATE="$(date +'%a %H:%M')"
    BAT="$(apm -l 2>/dev/null || echo -)"    # battery %
    TEMP="$(sysctl -n hw.acpi.thermal.tz0.temperature 2>/dev/null | cut -d. -f1 || echo -)"
    CPU="$(top -bn1 | awk '/CPU:/ {print $2}')"

    echo "S $DATE | 🔥 $CPU | 🔋 ${BAT}% | 🌡 ${TEMP}C" > "$PANEL_FIFO"
    sleep 2
done &

workspaces=""
sysinfo=""

# read events and render line for dzen2
while read -r line; do
    case "$line" in
        W*)
            # bspwm workspace report
            workspaces=""
            IFS=':' set -- ${line#?}
            for item; do
                s="${item%*}"
                n="${item#?}"
                case "$s" in
                    O*|F*|U*)  # focused
                        workspaces="${workspaces} ^bg(#a89984)^fg(#1d2021) ${n} ^fg()^bg()"
                        ;;
                    o*|f*|u*)  # occupied
                        workspaces="${workspaces} ${n}"
                        ;;
                    *)         # empty
                        workspaces="${workspaces} ^fg(#504945)${n}^fg()"
                        ;;
                esac
            done
            ;;
        S*)
            sysinfo="${line#S }"
            ;;
    esac

    echo " ${workspaces} ^fg(#504945)|^fg() ${sysinfo}"
done < "$PANEL_FIFO" | dzen2 \
    -p \
    -h "$BAR_HEIGHT" \
    -w "$SCREEN_WIDTH" \
    -x 0 -y 0 \
    -fg "$BAR_FG" \
    -bg "$BAR_BG" \
    -fn "$FONT"

