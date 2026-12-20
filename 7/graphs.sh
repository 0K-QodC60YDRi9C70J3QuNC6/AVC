#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build plots
if python3 -c 'import matplotlib' 2>/dev/null; then
    MPLCONFIGDIR="$PWD/build/mpl" python3 plot.py
else
    if ! docker image inspect avc7-plots >/dev/null 2>&1; then
        docker build -t avc7-plots - <<'DOCKER'
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends python3-matplotlib fonts-dejavu-core
WORKDIR /work
DOCKER
    fi
    docker run --rm --network=none -u "$(id -u):$(id -g)" -e MPLCONFIGDIR=/tmp/mpl \
        -v "$PWD/results:/work/results:ro" -v "$PWD/plot.py:/work/plot.py:ro" \
        -v "$PWD/plots:/work/plots" avc7-plots python3 plot.py
fi
