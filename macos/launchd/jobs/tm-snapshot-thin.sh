#!/bin/bash
#
# Hourly: keeps only the newest Time Machine local snapshot.
set -euo pipefail

tmutil listlocalsnapshotdates / | tail -n +2 | sed '$d' | while read -r date; do
  echo "Deleting local snapshot $date"
  tmutil deletelocalsnapshots "$date"
done
