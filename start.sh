#!/bin/bash
cd /workspaces/$(basename "$PWD")
tmux new-session -d -s mc "cd server && java -Xmx3G -jar server.jar nogui"
tmux new-session -d -s tunnel "playit"