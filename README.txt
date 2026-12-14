~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Overview: This readme details general descriptions and guidance for navigating this BEAGLE workshop directory, as part of the BEAGLE workshop at AGN UK 2026 (15th December). It contains two demos: GS-z11-1 (fitted with and without an AGN narrow-line-region component) and SMACS_S06355. Feel free to have an explore, and BEAGLE folks (Emma Curtis-Lake, Ryan Turney, Maddie Silcock) will be around for any questions along the way!

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

START HERE: AUK_BEAGLE_workshop_guide.pdf (in this folder) is the step-by-step guide to the workshop.
It helps you choose a track to suit your computer, explains what to install and download BEFORE the day
(Docker, the BEAGLE image, the templates), and takes you through the hands-on session. Follow the guide;
this README describes the files and repeats the commands in plain text, so you can copy them from here
if pasting from the PDF fails.

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Author: M. S. Silcock and Claude (on behalf of Emma Curtis-Lake)

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Getting started:

This whole directory is a BEAGLE "workdir": BEAGLE runs inside Docker, and this directory is mounted inside the container as /BEAGLE_virtual_workdir. The file env.list tells BEAGLE where params/, data/, templates/ and results/ are (paths inside the container; you do not need to edit it).

(1) Install Docker Desktop and give it at least 8 GB of memory, 10 GB if you can (Settings > Resources > Advanced).
(2) Download the templates (~3.3 GB + 27 MB):   bash templates/get_templates.sh
(3) Resume the GS-z11-1 AGN fit:                bash run_beagle.sh params/BEAGLE_spectral_fit_GSz11_AGN.param
    (the MultiNest sampling in results/GS-z11-1_AGN is already complete, so BEAGLE skips it and only computes the
     output results file, '*_BEAGLE.fits.gz' (~350 MB): this takes about 15 minutes, plus a few minutes the first
     time while Docker downloads the BEAGLE image)
(4) Post-process the results with pyp-beagle (plots + summary catalogue, about 1 minute):

    bash make_plots.sh AGN

    (make_plots.sh is a shortcut for this full command:
     bash run_pyp_beagle.sh -r results/GS-z11-1_AGN --plot-marginal --plot-triangle --json-triangle /BEAGLE_virtual_workdir/params/params_names.json --show-line-labels --json-line-labels /BEAGLE_virtual_workdir/params/emission_lines.json --wl-range 1.0 5.3 --compute-summary --json-summary /BEAGLE_virtual_workdir/params/summary_config_AGN.json )

    The plots appear in results/GS-z11-1_AGN/pyp-beagle/plot and the summary catalogue in
    results/GS-z11-1_AGN/pyp-beagle/data. Compare them with ours in results/GS-z11-1_AGN/pyp-beagle_reference.
    (bash run_pyp_beagle.sh --help lists all options)
(5) Afterwards, or if you have time: to compare with the fit without AGN, run

    bash run_beagle.sh params/BEAGLE_spectral_fit_GSz11_baseline.param
    bash make_plots.sh baseline

    This resume takes about 9 minutes. Start it only after (3) has finished: each BEAGLE run needs up to ~7.5 GB of memory, so two at once
    will not fit in Docker's memory limit.

Want to look at the finished results while BEAGLE runs, or skip running BEAGLE altogether?
Download the results files of both fits (~600 MB in total) - safe to run while BEAGLE is running:

    bash results/get_results.sh            (or: bash results/get_results.sh AGN / baseline)

They go into results/downloaded/GS-z11-1_AGN and results/downloaded/GS-z11-1_baseline (never into
the folders BEAGLE writes to). To plot them: bash make_plots.sh AGN downloaded  (or: baseline downloaded).
If you are not running BEAGLE, you can skip steps (2) and (3).
PyP-BEAGLE needs ~1 GB of memory on top of BEAGLE's: with less than 10 GB for Docker, wait for
BEAGLE to finish before running it. Without Docker, download the files directly:
    AGN fit:          https://drive.google.com/file/d/1VbwH6n13zjOJdGLYI1PUdkZMoUHOQBKw/view?usp=sharing
    fit without AGN:  https://drive.google.com/file/d/1PzXWSlxe0YdN_I3g_EDXUEAZ37l00g5u/view?usp=sharing

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Cloned this repository before 14th December? The results directories were reorganised. Update with:

    git checkout -- .
    git pull
    rm -rf results/GS-z11-1_baseline_fit results/GS-z11-1_baseline_to_resume

(the first line discards any local changes to files in the repository, e.g. MultiNest files rewritten by a run; your downloaded templates are kept).

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

File and directory menu:

results/GS-z11-1_AGN: this is the BEAGLE results directory for the fit to object GS-z11-1 (Scholtz+26) including an AGN narrow-line-region component (accretion luminosity, ionisation parameter, metallicity and dust-to-metal ratio of the NLR are fitted). It contains the input files for the fit in a dedicated directory, 'BEAGLE-input-files', the MultiNest files from the nested sampling process, '*MN*' (the sampling is complete), and our post-processing outputs (triangle and marginal plots, summary catalogue) in 'pyp-beagle_reference'. params/BEAGLE_spectral_fit_GSz11_AGN.param writes its results here (RESULTS DIRECTORY), and with NEST RESUME = T in params/MCMC_example.param, BEAGLE picks up the finished sampling instead of starting from scratch, and only computes the output results file '*_BEAGLE.fits.gz'. That file is not included because it is too large for GitHub; resuming the fit (Getting started, step 3) regenerates it. Your own pyp-beagle outputs go in 'pyp-beagle', next to 'pyp-beagle_reference'.

results/GS-z11-1_baseline: the same, for the baseline fit to GS-z11-1 without the AGN component (output results file ~260 MB). It is written by params/BEAGLE_spectral_fit_GSz11_baseline.param.

make_plots.sh: makes the pyp-beagle plots and summary catalogue for one fit ('bash make_plots.sh AGN', 'baseline', or with 'downloaded' for the files from results/get_results.sh). It runs run_pyp_beagle.sh with the full set of options; open it to see the command.

results/get_results.sh: downloads the finished results files ('*_BEAGLE.fits.gz') of the two GS-z11-1 fits from Google Drive into results/downloaded/, with a copy of each fit's 'BEAGLE-input-files' so pyp-beagle can be run on them. It checks the files, resumes interrupted downloads and skips files already downloaded.

results/SMACS_S06355_fiducial_fit: this is an example BEAGLE results directory, specifically for the baseline fit to object SMACS S06355 (Silcock+25) which comprises basic BEAGLE settings. It includes the input files for the fit in a dedicated directory, 'BEAGLE-input-files', the MultiNest files from the nested sampling process, '*MN*', and the post-processing files (including triangle and marginal plots) in the 'pyp-beagle' directory. The output results file, '*_BEAGLE.fits.gz', is not included because it is too large for GitHub.

dust/attenuation: this directory contains the dust attenuation curves BEAGLE reads if you change 'attenuation_type' in the parameter file to Calzetti ('CALZETTI_AJ97') or to MW, LMC or SMC ('MW_LMC_SMC_curves.txt'). The demo fits use the Charlot & Fall (2000) model (CF00), which does not need these files.

templates: this directory is where templates/get_templates.sh places the stellar + nebular templates necessary to run/continue the GS-z11-1 BEAGLE fits ('ineb_June16_mup300'), and the AGN narrow-line-region templates ('agn_nlr_May2020', needed for the AGN fit). In particular, you will need those referenced in params/BEAGLE_spectral_fit_GSz11_baseline.param and params/BEAGLE_spectral_fit_GSz11_AGN.param : 'cb2016_n2_mup300_N015_O01_deplO70_C100_Jun16' (and, for the AGN fit, 'nlr_fits_May2020_list.dat'). The stellar + nebular templates for the SMACS_S06355 fit ('cb2016_n2_mup100_N015_O01_deplO70_C100_June16', referenced in params/BEAGLE_indices_and_phot_fit_SMACS_S06355_fiducial.param) are not available for download yet, so for now that demo is for exploring the example results.

data: this directory contains the R100 PRISM spectrum of object GS-z11-1, '20015720_R100_combined_spec_PJ.fits' (20015720 is the NIRSpec ID for GS-z11-1), source: J. Scholtz and P. Jakobsen. It also contains the spectrum list, '*.list', for BEAGLE to read, as well as the redshift file, '20015720_redshift.fits', that BEAGLE reads during fitting (you can see this referenced in the GS-z11-1 parameter files). For SMACS S06355 it contains the data file which includes emission line fluxes, photometric fluxes, and redshift information ('SMACS_S06355_indices_and_phot_data.fits'), and a file including photometric filter throughput information ('JADES_UVJ.FILTER.fits').

params: this directory contains the general parameter files used when setting off the BEAGLE runs, 'BEAGLE_spectral_fit_GSz11_AGN.param', 'BEAGLE_spectral_fit_GSz11_baseline.param' and 'BEAGLE_indices_and_phot_fit_SMACS_S06355_fiducial.param', the sampling parameter files for the fitting process, 'MCMC_example.param' (GS-z11-1) and 'MCMC_example2.param' (SMACS_S06355), the emission line configuration for BEAGLE, 'sensible_labels_wavelengths_orderchange.dat', and for SMACS_S06355 the photometric filters configuration file, 'filters_config.dat', and the emission line (spectral indices) configuration, 'emission_config.dat'. It also contains the .json files used by pyp-beagle (below).

params/calibration_correction.json: this is a JSON file containing multiplicative polynomial coefficients generally used for scaling the absolute continuum level of the spectrum to photometry (effectively). pyp-beagle only reads it with the --show-calibration-correction option; the GS-z11-1 fits do not include photometry, so it is not needed for post-processing them.

params/emission_lines.json: this contains a collection of emission lines to be overplotted in the spectral marginal plot that pyp-beagle makes upon post-processing the BEAGLE fit results.

params/params_names.json: this contains a collection of parameters to be included in the triangle plot that pyp-beagle makes upon post-processing the BEAGLE fit results. One can find the parameters to choose from in the POSTERIOR PDF extension of the BEAGLE results fits.gz file.

params/summary_config_AGN.json and params/summary_config_baseline.json: these list the extensions and columns of the BEAGLE results fits.gz file that pyp-beagle summarises (mean, median, maximum-a-posteriori value and 68% credible interval) in the summary catalogue. Every extension listed must exist in the results file, which is why the baseline fit (no 'AGN EMISSION' extension) has its own file. Do not list the same column name in two extensions (e.g. a line flux in both 'HII EMISSION' and 'AGN EMISSION'): pyp-beagle 0.10.23 then silently writes the same, wrong, values into both. That is why the AGN file summarises line fluxes in 'HII EMISSION' only.

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Top Tips:

(1) When running pyp-beagle, give the .json files with their full path inside the container, /BEAGLE_virtual_workdir/params/... (as in Getting started, step 4): pyp-beagle looks for a bare file name inside the results directory, not in params/. pyp-beagle reads the parameter file from the results directory's 'BEAGLE-input-files', so you do not need to pass one with -p.

(2) If you are resuming a BEAGLE fit, be sure to delete any zero-size fits.gz files and .lock files (BEAGLE skips an object if either exists), and make sure NEST RESUME = T in the MCMC parameter file (params/MCMC_example.param for GS-z11-1, params/MCMC_example2.param for SMACS_S06355; copies are in each results directory's BEAGLE-input-files, as 'MCMC2_NIRSpec.param' for SMACS_S06355).

(3) BEAGLE compares the parameter file, and the files it points to, with the copies in the results directory's 'BEAGLE-input-files', and stops with an error if they differ in any way (even a comment). So if you edit a parameter file, change RESULTS DIRECTORY to a new directory too. Always run the parameter files in params/, not the copies inside 'BEAGLE-input-files' (those in results/SMACS_S06355_fiducial_fit have out-of-date paths).

(4) The '*_BEAGLE.fits.gz' results files are ignored by git (see .gitignore), so they will not get in the way of a git pull.

(5) Windows/Linux: do not run the scripts with sudo (if Docker only works with sudo, run 'sudo usermod -aG docker $USER' and log out and back in). The scripts run Docker as you, so the files it writes belong to you. If an earlier run left files you can only delete with sudo, fix them once from inside this folder: sudo chown -R $(id -u):$(id -g) .
