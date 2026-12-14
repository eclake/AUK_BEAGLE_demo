#!/bin/bash
# Download the BEAGLE templates needed for the GS-z11-1 demo into this folder:
#   ineb_June16_mup300/  stellar + nebular templates   (~3.3 GB download, ~3.7 GB unpacked)
#   agn_nlr_May2020/     AGN narrow-line-region templates (~27 MB download, ~31 MB unpacked)
#
# Usage (from anywhere):
#   bash templates/get_templates.sh
#
# Templates already present are skipped. If a download is interrupted, just run
# the script again: it resumes.

set -euo pipefail
cd "$(dirname "$0")"

count_files() { find "$1" -type f | wc -l | tr -d ' '; }

# True if all template sets are already unpacked
all_present() {
    [ -d ineb_June16_mup300 ] && [ "$(count_files ineb_June16_mup300)" -ge 323 ] &&
    [ -d agn_nlr_May2020 ]    && [ "$(count_files agn_nlr_May2020)" -ge 4 ]
}

if all_present; then
    echo "All templates already present in $(pwd) -- nothing to do."
    exit 0
fi

# If curl or unzip is missing on this computer, run this same script inside the
# BEAGLE Docker image instead (it has both). --user keeps the files owned by you.
IMAGE=${BEAGLE_IMAGE:-docker.io/eclake/beagle_dev:workshop}
if ! command -v curl >/dev/null || ! command -v unzip >/dev/null; then
    if ! command -v docker >/dev/null; then
        echo "ERROR: this script needs 'curl' and 'unzip', or Docker. Please install one of them."
        exit 1
    fi
    echo "curl/unzip not found: running the download inside the BEAGLE Docker image instead."
    exec docker run --rm --user "${SUDO_UID:-$(id -u)}:${SUDO_GID:-$(id -g)}" -e HOME=/tmp \
        -v "$(pwd)":/templates -w /templates "$IMAGE" bash get_templates.sh
fi

# get_set <folder> <Google Drive file id> <expected MD5> <minimum number of files> <size, for messages>
get_set() {
    local dir=$1 file_id=$2 expected_md5=$3 min_files=$4 size=$5
    local zip="${dir}.zip"
    local url="https://drive.usercontent.google.com/download?id=${file_id}&export=download&confirm=t"

    if [ -d "$dir" ] && [ "$(count_files "$dir")" -ge "$min_files" ]; then
        echo "$dir: already present -- skipping."
        return 0
    fi

    echo "$dir: downloading $zip ($size) ..."
    curl -L --fail -C - -o "$zip" "$url"

    echo "$dir: checking the download ..."
    local md5
    if command -v md5sum >/dev/null; then
        md5=$(md5sum "$zip" | cut -d' ' -f1)
    else
        md5=$(md5 -q "$zip")
    fi
    if [ "$md5" != "$expected_md5" ]; then
        echo "ERROR: checksum mismatch for $zip (got $md5, expected $expected_md5)."
        echo "Delete $(pwd)/$zip and run this script again."
        exit 1
    fi

    echo "$dir: unpacking ..."
    unzip -q -o "$zip"
    rm -rf __MACOSX        # macOS metadata included in the zip; not needed
    rm -f "$zip"

    local n
    n=$(count_files "$dir")
    if [ "$n" -lt "$min_files" ]; then
        echo "ERROR: expected at least $min_files files in $dir, found $n."
        exit 1
    fi
    echo "$dir: done ($n files)."
}

# 323 = 1 list file + 294 .ineb + 14 .ised + 14 .4color
get_set ineb_June16_mup300 1-syxmUFMh6qG-Wqn81qKyhooB4EQBzRt fc0e86acac07d92148475027138e503b 323 "~3.3 GB"
# 4 = 1 list file + 3 .fits
get_set agn_nlr_May2020    1Cv5IMfqOaUCEiEVkXDthoC9AWLn0Zo3J cae54486376ad5f109afd9f087e8e259 4   "~27 MB"

echo "All templates ready in $(pwd)"
