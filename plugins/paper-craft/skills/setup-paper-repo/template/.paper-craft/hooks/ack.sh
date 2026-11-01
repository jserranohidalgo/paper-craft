#!/usr/bin/env bash
# Acknowledge the current uncommitted changes as deliberate, so the checkpoint gate stops asking.
# usage: ack.sh SESSION_ID
. "$(dirname "$0")/lib.sh"; root
st=$(state_dir); tree_fp > "$st/${1:-manual}.ack" && echo "acknowledged current working tree for session ${1:-manual}"
