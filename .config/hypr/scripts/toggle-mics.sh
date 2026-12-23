#!/bin/sh
# Mute all microphones, or unmute all of them if every one is already muted.
export LC_ALL=C

mics=$(pactl list short sources | awk '$2 !~ /\.monitor$/ { print $2 }')

state=0
for mic in $mics; do
    [ "$(pactl get-source-mute "$mic")" = "Mute: no" ] && state=1
done

for mic in $mics; do
    pactl set-source-mute "$mic" "$state"
done

if [ "$state" = 1 ]; then msg="Microphones muted"; else msg="Microphones live"; fi
notify-send -t 2000 -h string:x-canonical-private-synchronous:mic-toggle "$msg"
