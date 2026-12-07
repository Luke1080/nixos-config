#!/bin/fish

set last_pip_id ""

while true
    set pip_id (niri msg windows 2>/dev/null | grep -B2 -i "picture.in.picture" | grep "Window ID" | grep -o "[0-9]*" | head -1)

    if test -z "$pip_id"
        set last_pip_id ""
        sleep 1
        continue
    end

    if test "$pip_id" != "$last_pip_id"
        niri msg action move-window-to-monitor --id $pip_id "HDMI-A-1"
        sleep 0.15
        set pip_size (niri msg windows 2>/dev/null | grep -A20 -i "picture.in.picture" | grep "Window size" | grep -o "[0-9]* x [0-9]*" | head -1)
        if test "$pip_size" != "1920 x 1080"
            niri msg action fullscreen-window --id $pip_id
        end
        set last_pip_id $pip_id
    end

    sleep 0.3
end
