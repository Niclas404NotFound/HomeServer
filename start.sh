
#!/bin/bash

SESSION="tor-server"

TOR_BIN="/var/mobile/tor-install/bin/tor"
TORRC="/var/mobile/tor-data/torrc"

SERVER_DIR="/var/mobile/web-server"
PYTHON="$SERVER_DIR/.venv/bin/python"

# Create or attach to tmux session
if [ -z "$TMUX" ]; then
    if tmux has-session -t "$SESSION" 2>/dev/null; then
        exec tmux attach-session -t "$SESSION"
    else
        exec tmux new-session -d -s "$SESSION" "$0"
    fi
fi

# Tor supervisor
(
    while true; do
        echo "[TOR] Starting..."
        "$TOR_BIN" -f "$TORRC"
        echo "[TOR] Exited. Restarting in 5 seconds..."
        sleep 5
    done
) &

# Python server supervisor
(
    cd "$SERVER_DIR" || exit 1

    while true; do
        echo "[SERVER] Starting..."
        "$PYTHON" run.py
        echo "[SERVER] Exited. Restarting in 5 seconds..."
        sleep 5
    done
) &

wait
