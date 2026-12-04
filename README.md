# specialrate-data

Open, anonymized daily aggregates of Korean special-rate term deposits and installment savings.

- Landing page (GitHub Pages): `index.html`
- Dataset: `specialrate_aggregates_v1.csv` (2,263 cells, 2026-11-25 – 2026-12-04 KST)
- Schema: `DATA_DICTIONARY.md` · `datapackage.json`
- Checksum & coverage: `dataset_stats.json`
- Citation: `CITATION.cff` · License: `LICENSE` (CC BY 4.0)
- Zenodo DOI: `10.5281/zenodo.24810212`

## Deployment (GitHub Pages)
1. Create a **public** repository named `specialrate-data`.
2. Upload the files in this folder to the repository root.
3. Settings → Pages → Source: **Deploy from a branch** → Branch: `main`, folder: `/ (root)` → Save.
4. The page appears at `https://specialrate.github.io/specialrate-data/`.
5. (Recommended) Cloudflare redirect: `special-rate.com/data/*` → `https://specialrate.github.io/specialrate-data/:splat` (301).
   This keeps the canonical URL `https://special-rate.com/data/` working without touching the site build.

## Update
Replace the CSV and stats each month; bump `version` in `CITATION.cff`/`datapackage.json` and mint a new Zenodo version.