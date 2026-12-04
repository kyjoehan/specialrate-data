# Data Dictionary — SpecialRate Aggregates v1

**File:** `specialrate_aggregates_v1.csv` (UTF-8, comma-separated, header row)
**Coverage:** 2026-11-25 to 2026-12-04 (KST) — 10 collection days, 14 snapshot batches
**Unit of observation:** one row = (date, collection batch, institution group, product type, term bucket, rate bucket)

## Columns

| # | Column | Type | Description |
|---|--------|------|-------------|
| 1 | `date` | date (YYYY-MM-DD) | Snapshot date, Korea Standard Time (UTC+9). |
| 2 | `collected_at` | time (HH:MM) | Time of the collection batch on that date (KST). Intraday re-runs appear as separate batches. |
| 3 | `institution_group` | string | One of: `Banks`, `Saemaul Geumgo`, `Unit Nonghyup`, `Shinhyup`, `Suhyup`, `Sanlim`. |
| 4 | `institution_group_ko` | string | Korean label of the institution group (은행권, 새마을금고, 단위농협, 신협, 수협, 산림조합). |
| 5 | `institution_subtype` | string | Finer official classification, e.g. `Commercial banks`, `Regional banks`, `Internet-only banks`, `Savings banks`, `Policy banks`, `Post office`. |
| 6 | `product_type` | string | `term_deposit` (정기예금, lump-sum deposit) or `installment_savings` (적금, installment savings). |
| 7 | `term_bucket` | string | Contract term bucket in months: `0-3`, `3-6`, `6-12`, `12-24`, `24-36`, `36+`, `other`, `unknown`. Ranges are normalized to the upper bound they belong to. |
| 8 | `rate_bucket` | string | Total annual rate bucket, percent p.a., lower bound inclusive and upper bound exclusive, e.g. `3.6-3.7`. The site collects 12-month products only. |
| 9 | `products` | integer | Number of distinct product rows in this cell. Cells with fewer than 3 products are suppressed (k-anonymity, k=3). |
| 10 | `avg_total_rate` | number | Mean total annual rate (base + bonus/preferential), percent p.a., rounded to 2 decimals. |

## Definitions

- **Total rate**: the advertised maximum annual rate = base rate + preferential (bonus) rate, as published by the institution.
- **Institution group**: top-level source grouping used by the SpecialRate dashboard. `Banks` covers commercial, regional, internet-only, savings, policy banks and the post office.
- **Snapshot batch**: the dashboard collects six times per day (00:00, 04:00, 08:00, 12:00, 16:00, 20:00 KST). A batch is archived once it passes completeness checks. Manual re-runs are archived as separate batches.
- **Suppression**: any cell with `products < 3` is omitted, and `suppressed_cells` in the release metadata records the count.

## What is NOT included

- Institution names, branch names, product names, URLs and any contact details.
- Individual product rows (only aggregated cells).
- Any personal data. The source is public disclosure pages; no customer information is collected.

## Recommended citation

```
SpecialRate (2026). SpecialRate — Korean special-rate deposit & savings aggregates, v1.0.1 [Data set].
Zenodo. https://doi.org/10.5281/zenodo.24810211
```

License: CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).