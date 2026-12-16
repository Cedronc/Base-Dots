#!/bin/zsh
# shellcheck shell=bash

SESSIONNAME="script"
if ! tmux has-session -t "$SESSIONNAME" &> /dev/null; then
    tmux new-session -s "$SESSIONNAME" -n script -d
    # shellcheck disable=SC2088  # typed text: the pane's shell expands ~ when executing
    tmux send-keys -t "$SESSIONNAME" "~/bin/script" C-m
fi

tmux attach -t "$SESSIONNAME"
