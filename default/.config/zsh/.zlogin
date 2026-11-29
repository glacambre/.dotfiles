if [[ $(tty) = "/dev/tty1" ]] ; then
    # if running in the first tty, try running these daemons
    # if command -v dbus-launch >/dev/null 2>/dev/null ; then
    #     if [ "$(pidof dbus-daemon)" = "" ] ; then
    #         export $(dbus-launch)
    #     fi
    # fi
    if command -v sway >/dev/null 2>/dev/null; then
        # export WLR_DRM_DEVICES=/dev/dri/card1
        if command -v uwsm >/dev/null 2>/dev/null && uwsm check may-start 1 ; then
            exec systemd-cat -t uwsm_start uwsm start sway.desktop
        else
            export XDG_CURRENT_DESKTOP=sway
            export XDG_SESSION_TYPE=wayland
            exec sway
        fi
    fi
    if command -v startx >/dev/null 2>/dev/null ; then
        exec startx -- :0 vt1
    fi
fi
