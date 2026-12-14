#!/bin/bash
# Run BEAGLE inside the workshop Docker image (eclake/beagle_dev:workshop).
# This folder (the one containing this script) is your BEAGLE workdir: it is
# mounted inside the container as /BEAGLE_virtual_workdir.
#
# Usage:
#   bash run_beagle.sh <param-file>
#
# <param-file> is relative to this folder, e.g.:
#   bash run_beagle.sh params/BEAGLE_spectral_fit_GSz11_baseline.param

WORKDIR="$(cd "$(dirname "$0")" && pwd)"

# Set BEAGLE_IMAGE to use a different (e.g. locally built) image; the pull is then skipped.
IMAGE=${BEAGLE_IMAGE:-docker.io/eclake/beagle_dev:workshop}

if [ -z "$1" ]; then
    echo "Usage: bash run_beagle.sh <param-file>"
    echo ""
    echo "  <param-file> is relative to ${WORKDIR}, e.g.:"
    echo "  bash run_beagle.sh params/BEAGLE_spectral_fit_GSz11_baseline.param"
    exit 1
fi

if [ ! -f "${WORKDIR}/$1" ]; then
    echo "ERROR: Param file not found: ${WORKDIR}/$1"
    exit 1
fi

if [ ! -f "${WORKDIR}/env.list" ]; then
    echo "ERROR: env.list not found in ${WORKDIR}"
    exit 1
fi

# docker pull resolves your CPU architecture (Intel/AMD or Apple Silicon) automatically
if [ -z "${BEAGLE_IMAGE}" ]; then
    docker pull "${IMAGE}"
fi

echo "Starting BEAGLE run..."
echo "  Param file : $1"
echo "  Results    : see RESULTS DIRECTORY in the param file"
echo ""

# --user runs the container as you (not root), so the files it writes belong to you
# (on Linux/WSL they would otherwise be owned by root). SUDO_UID covers "sudo bash ...".
# HOME=/tmp gives that user a writable home folder (matplotlib/LaTeX caches).
# GCOV_PREFIX: the image's BEAGLE is built with --coverage; this sends its coverage
# files to /tmp instead of the root-owned /src (avoids ~240 "profiling: Cannot open" lines).
docker run --rm \
  --user "${SUDO_UID:-$(id -u)}:${SUDO_GID:-$(id -g)}" \
  -e HOME=/tmp \
  -e GCOV_PREFIX=/tmp/gcov \
  -v "${WORKDIR}:/BEAGLE_virtual_workdir" \
  --env-file "${WORKDIR}/env.list" \
  "${IMAGE}" \
  BEAGLE --parameter-file "/BEAGLE_virtual_workdir/$1" --fit
