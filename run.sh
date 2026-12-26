#!/bin/sh
set -eu

cd "$(dirname "$0")"

IMAGE="${FAMINE_IMAGE:-famine-dev}"

docker build -f - -t "$IMAGE" . <<'EOF'
FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        nasm make binutils gcc libc6-dev file strace \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /famine
COPY Makefile /famine/Makefile
COPY src /famine/src
COPY inc /famine/inc
CMD ["/bin/bash"]
EOF

if [ -t 0 ] && [ -t 1 ]; then
    exec docker run --rm -it "$IMAGE" "$@"
fi
exec docker run --rm -i "$IMAGE" "$@"
