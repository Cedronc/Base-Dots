#!/bin/zsh
# shellcheck shell=bash

SESSIONNAME="Dots"
if ! tmux has-session -t "$SESSIONNAME" &> /dev/null; then
    tmux new-session -d -s "$SESSIONNAME" -n lazygit -c ~/Base-Dots/.
    tmux send-keys -t "$SESSIONNAME" "lazygit" C-m
    tmux new-window -n nvim -c ~/Base-Dots/.
    tmux send-keys -t "$SESSIONNAME" "nvim ." C-m
    tmux new-window -c ~/Base-Dots/. -n stow
fi

tmux attach -t "$SESSIONNAME"
