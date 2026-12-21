#!/bin/bash
set -euo pipefail
SCRIPT=$(readlink -f "$0")
DIR=${SCRIPT%/*}
export LD_LIBRARY_PATH="$DIR/lib:${LD_LIBRARY_PATH:-}"
exec "$DIR/bin/vipsheader" "$@"
