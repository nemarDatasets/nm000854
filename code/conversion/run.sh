#!/usr/bin/env bash
# Re-run the BIDS conversion of figshare_28194431 from the source release (converter commit 9358c77f67).
# usage: bash code/conversion/run.sh <folder of the downloaded source release> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at that folder instead of the campaign path
# (/path/to/project/fnirs500-20261103/data/figshare/28194431). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
SRC=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$(cd "$(dirname "$0")" && pwd)
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id figshare_28194431 --source "$SRC" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/figshare_28194431.json" --commit 9358c77f67
