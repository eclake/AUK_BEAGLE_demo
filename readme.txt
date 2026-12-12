~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Overview: This readme details general descriptions and guidance for navigating this GS-z11-1 directory, as part of the BEAGLE workshop at AGN UK 2026 (15th December). Feel free to have an explore, and BEAGLE folks (Emma Curtis-Lake, Ryan Turney, Maddie Silcock) will be around for any questions along the way!

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Author: M. S. Silcock

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

File and directory menu:

BEAGLE_spectral_GSz11_baseline_fit: this is an example BEAGLE results directory, specifically for the baseline fit to object GS-z11 (Scholtz+26) which comprises basic BEAGLE settings. It includes the input files for the fit in a dedicated directory, 'BEAGLE-input-files', the MultiNest files from the nested sampling process, '*MN*', and the output results file, '*fits.gz'. Additionally, you can find the post-processing files (including triangle and marginal plots) in the 'pyp-beagle' directory.

templates: this directory is where you can place the nebular templates necessary to run/continue the baseline BEAGLE fit if you wish. In particular, you will need those referenced in params/BEAGLE_spectral_fit_GSz11_baseline.param : 'cb2016_n2_mup300_N015_O01_deplO70_C100_Jun16'.

data: this directory contains the R100 PRISM spectrum of object GS-z11-1, '20015720_R100_combined_spec_PJ.fits' (20015720 is the NIRSpec ID for GS-z11-1), source: J. Scholtz and P. Jakobsen. It also contains the spectrum list, '*.list', for BEAGLE to read, as well as the redshift file, '20015720_redshift.fits', that BEAGLE reads during fitting (you can see this referenced in params/BEAGLE_spectral_fit_GSz11_baseline.param).

params: this directory contains the general parameter file used when setting off the baseline BEAGLE run, 'BEAGLE_spectral_fit_GSz11_baseline.param', the sampling parameter file for the fitting process, 'MCMC_example.param', and the emission line configuration for BEAGLE, 'sensible_labels_wavelengths_orderchange.dat'.

calibration_correction.json: this is a JSON file containing multiplicative polynomial coefficients generally used for scaling the absolute continuum level of the spectrum to photometry (effectively). The baseline fit in 'BEAGLE_spectral_GSz11_baseline_fit' does not include photometry, so this .json file is not necessary for post-processing, though pyp-beagle often likes to check it exists :)

emission_lines.json: this contains a collection of emission lines to be overplotted in the spectral marginal plot that pyp-beagle makes upon post-processing the BEAGLE fit results.

params_names.json: this contains a collection of parameters to be included in the triangle plot that pyp-beagle makes upon post-processing the BEAGLE fit results. One can find the parameters to choose from in the POSTERIOR PDF extension of the BEAGLE results fits.gz file.

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Top Tips:

(1) When running pyp-beagle to post-process a fit, make sure you guide pyp-beagle to the .json files it needs to read. This is especially important for the marginal plots.

(2) If you are resuming a BEAGLE fit, be sure to delete any zero-size fits.gz files and .lock files, and make sure NEST RESUME = T in the MCMC_example.param file (this can be found in BEAGLE_spectral_GSz11_baseline_fit/BEAGLE-input-files).
 
