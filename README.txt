~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Overview: This readme details general descriptions and guidance for navigating this BEAGLE workshop directory, as part of the BEAGLE workshop at AGN UK 2026 (15th December). It contains two demos, GS-z11-1 and SMACS_S06355. Feel free to have an explore, and BEAGLE folks (Emma Curtis-Lake, Ryan Turney, Maddie Silcock) will be around for any questions along the way!

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Author: M. S. Silcock and Claude (on behalf of Emma Curtis-Lake)

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Getting started:

This whole directory is a BEAGLE "workdir": BEAGLE runs inside Docker, and this directory is mounted inside the container as /BEAGLE_virtual_workdir. The file env.list tells BEAGLE where params/, data/, templates/ and results/ are (paths inside the container; you do not need to edit it).

(1) Install Docker Desktop and give it at least 10 GB of memory (Settings > Resources > Advanced).
(2) Download the templates (~3.3 GB + 27 MB):   bash templates/get_templates.sh
(3) Resume the GS-z11-1 baseline fit:           bash run_beagle.sh params/BEAGLE_spectral_fit_GSz11_baseline.param
    (the MultiNest sampling in results/GS-z11-1_baseline_to_resume is already complete, so BEAGLE skips it and only
     computes the output results file, '*_BEAGLE.fits.gz': this takes about 10 minutes)
(4) Post-process the results with pyp-beagle:   bash run_pyp_beagle.sh -r results/GS-z11-1_baseline_to_resume -p params/BEAGLE_spectral_fit_GSz11_baseline.param --plot-marginal
    (bash run_pyp_beagle.sh --help lists all options) [command to be confirmed after testing]

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

File and directory menu:

results/GS-z11-1_baseline_fit: this is an example BEAGLE results directory, specifically for the baseline fit to object GS-z11 (Scholtz+26) which comprises basic BEAGLE settings. It includes the input files for the fit in a dedicated directory, 'BEAGLE-input-files', the MultiNest files from the nested sampling process, '*MN*', and the post-processing files (including triangle and marginal plots) in the 'pyp-beagle' directory. The output results file, '*_BEAGLE.fits.gz' (~260 MB), is not included because it is too large for GitHub; resuming the fit (Getting started, step 3) regenerates it.

results/GS-z11-1_baseline_to_resume: this contains the same GS-z11-1 baseline fit as results/GS-z11-1_baseline_fit, but without the pyp-beagle outputs: the MultiNest '*MN*' files (the sampling is complete) and 'BEAGLE-input-files'. params/BEAGLE_spectral_fit_GSz11_baseline.param writes its results here (RESULTS DIRECTORY), and with NEST RESUME = T in params/MCMC_example.param, BEAGLE picks up the finished sampling instead of starting from scratch, and only computes the output results file '*_BEAGLE.fits.gz'. The example in results/GS-z11-1_baseline_fit is not touched.

results/SMACS_S06355_fiducial_fit: this is an example BEAGLE results directory, specifically for the baseline fit to object SMACS S06355 (Silcock+25) which comprises basic BEAGLE settings. It includes the input files for the fit in a dedicated directory, 'BEAGLE-input-files', the MultiNest files from the nested sampling process, '*MN*', and the post-processing files (including triangle and marginal plots) in the 'pyp-beagle' directory. The output results file, '*_BEAGLE.fits.gz', is not included because it is too large for GitHub.

dust/attenuation: this directory contains the dust attenuation curves BEAGLE reads if you change 'attenuation_type' in the parameter file to Calzetti ('CALZETTI_AJ97') or to MW, LMC or SMC ('MW_LMC_SMC_curves.txt'). The demo fits use the Charlot & Fall (2000) model (CF00), which does not need these files.

templates: this directory is where templates/get_templates.sh places the stellar + nebular templates necessary to run/continue the GS-z11-1 BEAGLE fit ('ineb_June16_mup300'), and the AGN narrow-line-region templates ('agn_nlr_May2020'). In particular, you will need those referenced in params/BEAGLE_spectral_fit_GSz11_baseline.param : 'cb2016_n2_mup300_N015_O01_deplO70_C100_Jun16'. The stellar + nebular templates for the SMACS_S06355 fit ('cb2016_n2_mup100_N015_O01_deplO70_C100_June16', referenced in params/BEAGLE_indices_and_phot_fit_SMACS_S06355_fiducial.param) are not available for download yet, so for now that demo is for exploring the example results.

data: this directory contains the R100 PRISM spectrum of object GS-z11-1, '20015720_R100_combined_spec_PJ.fits' (20015720 is the NIRSpec ID for GS-z11-1), source: J. Scholtz and P. Jakobsen. It also contains the spectrum list, '*.list', for BEAGLE to read, as well as the redshift file, '20015720_redshift.fits', that BEAGLE reads during fitting (you can see this referenced in params/BEAGLE_spectral_fit_GSz11_baseline.param). For SMACS S06355 it contains the data file which includes emission line fluxes, photometric fluxes, and redshift information ('SMACS_S06355_indices_and_phot_data.fits'), and a file including photometric filter throughput information ('JADES_UVJ.FILTER.fits').

params: this directory contains the general parameter files used when setting off the BEAGLE runs, 'BEAGLE_spectral_fit_GSz11_baseline.param' and 'BEAGLE_indices_and_phot_fit_SMACS_S06355_fiducial.param', the sampling parameter files for the fitting process, 'MCMC_example.param' (GS-z11-1) and 'MCMC_example2.param' (SMACS_S06355), the emission line configuration for BEAGLE, 'sensible_labels_wavelengths_orderchange.dat', and for SMACS_S06355 the photometric filters configuration file, 'filters_config.dat', and the emission line (spectral indices) configuration, 'emission_config.dat'. It also contains the .json files used by pyp-beagle (below).

params/calibration_correction.json: this is a JSON file containing multiplicative polynomial coefficients generally used for scaling the absolute continuum level of the spectrum to photometry (effectively). The baseline fit in 'results/GS-z11-1_baseline_fit' does not include photometry, so this .json file is not necessary for post-processing. [to be confirmed after testing]

params/emission_lines.json: this contains a collection of emission lines to be overplotted in the spectral marginal plot that pyp-beagle makes upon post-processing the BEAGLE fit results.

params/params_names.json: this contains a collection of parameters to be included in the triangle plot that pyp-beagle makes upon post-processing the BEAGLE fit results. One can find the parameters to choose from in the POSTERIOR PDF extension of the BEAGLE results fits.gz file.

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Top Tips:

(1) When running pyp-beagle to post-process a fit, make sure you guide pyp-beagle to the .json files it needs to read (in params/). This is especially important for the marginal plots. [exact options to be confirmed after testing]

(2) If you are resuming a BEAGLE fit, be sure to delete any zero-size fits.gz files and .lock files, and make sure NEST RESUME = T in the MCMC parameter file (params/MCMC_example.param for GS-z11-1, params/MCMC_example2.param for SMACS_S06355; copies are in results/GS-z11-1_baseline_fit/BEAGLE-input-files and, as 'MCMC2_NIRSpec.param', in results/SMACS_S06355_fiducial_fit/BEAGLE-input-files).
