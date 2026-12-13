# templates/

BEAGLE reads its model templates from this folder (`$BEAGLE_TEMPLATES` in `env.list`).
The templates are too large for GitHub, so they are downloaded separately.

## Getting them

From the top of the repository:

```bash
bash templates/get_templates.sh
```

This downloads two template sets, checks them, and unpacks them here:

- `ineb_June16_mup300.zip` (~3.3 GB) -> `templates/ineb_June16_mup300/` (~3.7 GB)
- `agn_nlr_May2020.zip` (~27 MB) -> `templates/agn_nlr_May2020/` (~31 MB)

Sets that are already present are skipped. If a download is interrupted, run the
script again and it will resume. The script uses `curl` and `unzip`; if either is missing
on your computer, it automatically does the download inside the BEAGLE Docker image instead.

If the script does not work for you, download the zips by hand and unzip them inside
this folder:

- <https://drive.google.com/file/d/1-syxmUFMh6qG-Wqn81qKyhooB4EQBzRt/view?usp=sharing>
  (gives `templates/ineb_June16_mup300/...`)
- <https://drive.google.com/file/d/1Cv5IMfqOaUCEiEVkXDthoC9AWLn0Zo3J/view?usp=sharing>
  (gives `templates/agn_nlr_May2020/...`)

## What is in it

`ineb_June16_mup300/` holds the stellar + nebular emission templates (upper IMF mass
300 Msun) used by the GS-z11-1 demo (`params/BEAGLE_spectral_fit_GSz11_baseline.param`,
line `TEMPLATES NEBULAR`):

- `cb2016_n2_mup300_N015_O01_deplO70_C100_Jun16`: the list of templates BEAGLE reads;
- 294 `.ineb` files: nebular + stellar emission on a grid of 7 ionisation parameters x
  14 metallicities x 3 dust-to-metal ratios;
- 14 `.ised` and 14 `.4color` files: the stellar population spectra and returned-mass
  fractions, one per metallicity. These are not named in the list, but BEAGLE reads them
  from the same folder, so **keep the whole folder together**.

`agn_nlr_May2020/` holds the AGN narrow-line-region templates used by the BEAGLE-AGN fit
(`params/BEAGLE_spectral_fit_GSz11_AGN.param`, line `TEMPLATES AGN`):
`nlr_fits_May2020_list.dat` (the list BEAGLE reads) and three `.fits` files, one per
dust-to-metal ratio (xi = 0.1, 0.3, 0.5).

The SMACS_S06355 demo also needs `ineb_June16_C100`, which is not available for download yet.
