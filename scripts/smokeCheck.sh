#!/usr/bin/env bash
set -eou pipefail
cd "$(dirname "$0")/.."
rm -rf smoke_out && mkdir smoke_out

docker run --rm \
-v "$(pwd)/smoke:/app/smoke:ro" \
-v "$(pwd)/smoke_out:/app/results" \
calculator:ci smoke/smoke_input.csv results/smoke-results.csv

if diff -u smoke/smoke_expected.csv smoke_out/smoke-results.csv; then
    echo "SMOKE CHECK PASSED"
else
    echo "SMOKE CHECK FAILED"
    exit 1
fi