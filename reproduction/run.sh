#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p reproduction/results
sh reproduction/restore.sh
Rscript --vanilla reproduction/models.R
Rscript --vanilla reproduction/verify.R
