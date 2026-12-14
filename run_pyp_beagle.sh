#!/bin/bash
# Run PyP-BEAGLE (pyp_beagle, the BEAGLE post-processing tool) inside the
# workshop Docker image (eclake/beagle_dev:workshop). Plots are written into
# this folder, next to the BEAGLE results they were made from.
#
# Usage:
#   bash run_pyp_beagle.sh <pyp_beagle arguments>
#
# Paths are relative to this folder, e.g.:
#   bash run_pyp_beagle.sh -r results/GS-z11-1_AGN --plot-marginal
#   bash run_pyp_beagle.sh --help

WORKDIR="$(cd "$(dirname "$0")" && pwd)"

# Set BEAGLE_IMAGE to use a different (e.g. locally built) image; the pull is then skipped.
IMAGE=${BEAGLE_IMAGE:-docker.io/eclake/beagle_dev:workshop}

if [ -z "$1" ]; then
    echo "Usage: bash run_pyp_beagle.sh <pyp_beagle arguments>"
    echo ""
    echo "  Paths are relative to ${WORKDIR}, e.g.:"
    echo "  bash run_pyp_beagle.sh -r results/GS-z11-1_AGN --plot-marginal"
    echo "  bash run_pyp_beagle.sh --help"
    exit 1
fi

if [ ! -f "${WORKDIR}/env.list" ]; then
    echo "ERROR: env.list not found in ${WORKDIR}"
    exit 1
fi

if [ -z "${BEAGLE_IMAGE}" ]; then
    docker pull "${IMAGE}"
fi

# -w makes this folder the current directory inside the container, so the
# relative paths you pass (results/..., params/...) resolve against it.
# --user runs the container as you (not root), so the files it writes belong to you
# (on Linux/WSL they would otherwise be owned by root). SUDO_UID covers "sudo bash ...".
# HOME=/tmp gives that user a writable home folder (matplotlib/LaTeX caches).
docker run --rm \
  --user "${SUDO_UID:-$(id -u)}:${SUDO_GID:-$(id -g)}" \
  -e HOME=/tmp \
  -v "${WORKDIR}:/BEAGLE_virtual_workdir" \
  -w /BEAGLE_virtual_workdir \
  --env-file "${WORKDIR}/env.list" \
  "${IMAGE}" \
  pyp_beagle "$@"
