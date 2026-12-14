#!/bin/bash
# Make the PyP-BEAGLE plots and summary catalogue for one of the GS-z11-1 demo fits.
# A shortcut for the full run_pyp_beagle.sh command (see the bottom of this file).
#
# Usage (from inside the AUK_BEAGLE_demo folder):
#   bash make_plots.sh AGN                   # your AGN fit (results/GS-z11-1_AGN)
#   bash make_plots.sh baseline              # your fit without AGN (results/GS-z11-1_baseline)
#   bash make_plots.sh AGN downloaded        # the downloaded AGN results (results/downloaded/GS-z11-1_AGN)
#   bash make_plots.sh baseline downloaded
#
# The output appears in <results folder>/pyp-beagle/ (plot/ and data/).

WORKDIR="$(cd "$(dirname "$0")" && pwd)"

case "$1" in
    AGN|baseline) FIT=$1 ;;
    *) echo "Usage: bash make_plots.sh AGN|baseline [downloaded]"; exit 1 ;;
esac

case "$2" in
    "")         RESULTS=results/GS-z11-1_${FIT} ;;
    downloaded) RESULTS=results/downloaded/GS-z11-1_${FIT} ;;
    *) echo "Usage: bash make_plots.sh AGN|baseline [downloaded]"; exit 1 ;;
esac

if [ ! -s "${WORKDIR}/${RESULTS}/20015720_R100_combined_spec_PJ_BEAGLE.fits.gz" ]; then
    echo "ERROR: no results file in ${RESULTS}/"
    if [ -z "$2" ]; then
        echo "Run BEAGLE first:   bash run_beagle.sh params/BEAGLE_spectral_fit_GSz11_${FIT}.param"
        echo "or download it:     bash results/get_results.sh ${FIT}   (then: bash make_plots.sh ${FIT} downloaded)"
    else
        echo "Download it first:  bash results/get_results.sh ${FIT}"
    fi
    exit 1
fi

echo "Making plots and summary catalogue for ${RESULTS} ..."
bash "${WORKDIR}/run_pyp_beagle.sh" -r "${RESULTS}" \
    --plot-marginal --plot-triangle \
    --json-triangle /BEAGLE_virtual_workdir/params/params_names.json \
    --show-line-labels \
    --json-line-labels /BEAGLE_virtual_workdir/params/emission_lines.json \
    --wl-range 1.0 5.3 \
    --compute-summary \
    --json-summary "/BEAGLE_virtual_workdir/params/summary_config_${FIT}.json" || exit 1

echo "Done: plots in ${RESULTS}/pyp-beagle/plot, summary catalogue in ${RESULTS}/pyp-beagle/data"
