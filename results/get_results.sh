#!/bin/bash
# Download the finished BEAGLE results files (*_BEAGLE.fits.gz) of the GS-z11-1 demo
# fits, to look at while your own BEAGLE run is going, or instead of running BEAGLE:
#   AGN       fit with an AGN narrow-line-region component  (~353 MB)
#   baseline  fit without the AGN component                  (~259 MB)
#
# Usage (from anywhere):
#   bash results/get_results.sh             # both fits
#   bash results/get_results.sh AGN         # only the AGN fit
#   bash results/get_results.sh baseline    # only the fit without AGN
#
# The files go into results/downloaded/GS-z11-1_<fit>/ (never into the folders BEAGLE
# writes to, so this is safe to run while BEAGLE is running), together with a copy of
# that fit's BEAGLE-input-files/, so PyP-BEAGLE can be run on them:
#   bash run_pyp_beagle.sh -r results/downloaded/GS-z11-1_AGN ...
# Files already downloaded are skipped. If a download is interrupted, just run the
# script again: it resumes.

set -euo pipefail
cd "$(dirname "$0")"

RESULTS_FILE=20015720_R100_combined_spec_PJ_BEAGLE.fits.gz

case "${1:-all}" in
    all)      FITS="AGN baseline" ;;
    AGN)      FITS="AGN" ;;
    baseline) FITS="baseline" ;;
    *) echo "Usage: bash results/get_results.sh [AGN|baseline]"; exit 1 ;;
esac

# If curl is missing on this computer, run this same script inside the BEAGLE
# Docker image instead (it has curl). --user keeps the files owned by you.
IMAGE=${BEAGLE_IMAGE:-docker.io/eclake/beagle_dev:workshop}
if ! command -v curl >/dev/null; then
    if ! command -v docker >/dev/null; then
        echo "ERROR: this script needs 'curl', or Docker. Please install one of them."
        exit 1
    fi
    echo "curl not found: running the download inside the BEAGLE Docker image instead."
    exec docker run --rm --user "${SUDO_UID:-$(id -u)}:${SUDO_GID:-$(id -g)}" -e HOME=/tmp \
        -v "$(pwd)":/results -w /results "$IMAGE" bash get_results.sh "${1:-all}"
fi

# get_fit <fit name> <Google Drive file id> <expected MD5> <size, for messages>
get_fit() {
    local fit=$1 file_id=$2 expected_md5=$3 size=$4
    local dir="downloaded/GS-z11-1_${fit}"
    local out="${dir}/${RESULTS_FILE}"
    local part="${out}.part"
    local url="https://drive.usercontent.google.com/download?id=${file_id}&export=download&confirm=t"

    mkdir -p "$dir"
    # PyP-BEAGLE reads the parameter file from BEAGLE-input-files/
    cp -R "GS-z11-1_${fit}/BEAGLE-input-files" "$dir/"

    if [ -s "$out" ]; then
        echo "results/$dir: already downloaded -- skipping."
        return 0
    fi

    # Download to a .part file first, and rename it only once it has been checked.
    echo "results/$dir: downloading $RESULTS_FILE ($size) ..."
    curl -L --fail -C - -o "$part" "$url"

    echo "results/$dir: checking the download ..."
    local md5
    if command -v md5sum >/dev/null; then
        md5=$(md5sum "$part" | cut -d' ' -f1)
    else
        md5=$(md5 -q "$part")
    fi
    if [ "$md5" != "$expected_md5" ]; then
        echo "ERROR: checksum mismatch for $part (got $md5, expected $expected_md5)."
        echo "Delete $(pwd)/$part and run this script again."
        exit 1
    fi

    mv "$part" "$out"
    echo "results/$dir: done."
}

for fit in $FITS; do
    case $fit in
        AGN)      get_fit AGN      1VbwH6n13zjOJdGLYI1PUdkZMoUHOQBKw 4e17f87daad4ad8f209fed9213f99c18 "~353 MB" ;;
        baseline) get_fit baseline 1PzXWSlxe0YdN_I3g_EDXUEAZ37l00g5u c10022bd622910cfdb7d6893e6c3b390 "~259 MB" ;;
    esac
done

echo "Results files ready in $(pwd)/downloaded"
echo "Next: make the plots and summary catalogue with run_pyp_beagle.sh -r results/downloaded/GS-z11-1_<fit> (guide, Step B3)."
