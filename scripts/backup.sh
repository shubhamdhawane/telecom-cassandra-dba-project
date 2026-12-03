#!/usr/bin/env bash
# Prints a plan only. Snapshot creation requires approval.
set -euo pipefail
[ "$#" -eq 2 ] || { echo "Usage: $0 <keyspace> <snapshot_tag>"; exit 2; }
KS="$1"; TAG="$2"
[[ "$KS" =~ ^[A-Za-z0-9_]+$ && "$TAG" =~ ^[A-Za-z0-9_-]+$ ]] || { echo "Invalid argument"; exit 2; }
echo "NOT EXECUTED. Review disk headroom, scope, retention, off-node copy and approval."
echo "Planned command: nodetool snapshot -t ${TAG} ${KS}"
