#!/usr/bin/bash

activate_outer_venv() {
    local dir="$PWD"
    while [ "$dir" != "/" ]; do
        if [ -f "$dir/.venv/bin/activate" ]; then
            . "$dir/.venv/bin/activate"
            echo "Activated venv: $dir/.venv"
            return 0
        fi
        dir="$(dirname "$dir")"
    done
    return 1
}

activate_outer_venv

# 清除 IDE 终端注入的 LD_LIBRARY_PATH：其中携带的旧版 GLib 会优先于系统库被
# Playwright/Chromium 加载，导致 libatspi 报 "undefined symbol: g_once_init_leave_pointer"
unset LD_LIBRARY_PATH

nb run