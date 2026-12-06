# Rainfall and Flood Susceptibility Analysis

Analysis of a cleaned pluvial-flood dataset (144,013 classified records with GIS-style
terrain and rainfall features) using Python, SQL, Excel and Power BI.

> **Data note:** the data is **synthetic/GIS-derived** and the flood-susceptibility
> classes (`No_Flood`, `Low`, `Moderate`, `High`, `Very_High`) are **provided by the
> dataset**; this repository does not document how they were derived. They are
> described as provided, not re-defined. See [`data/README.md`](data/README.md).

## Overview

The project explores whether rainfall and terrain features (slope, curvature,
aspect, TWI, flow accumulation, drainage) differ across flood-susceptibility
classes.

## Problem statement

Flood-risk analysts want to know which conditions coincide with higher flood
susceptibility classes, and whether rainfall alone can distinguish them.

## Objectives

- Clean and inspect the dataset (missing values, duplicates, types).
- Describe rainfall patterns and flood-class distribution.
- Compare rainfall/terrain across flood classes.
- Measure the (linear) association between rainfall and flood class.

## Business / research questions

1. How are records distributed across the flood-susceptibility classes?
2. Does average rainfall differ between classes?
3. Is rainfall linearly associated with the flood class?
4. What data-quality issues affect the features?

## Dataset

- `data/raw/Pluvial_Flood_Dataset_Cleaned.xlsx`
- Columns: `X`, `Y`, `Slope`, `FA`, `Curvature`, `Aspect`, `TWI`, `Rainfall`,
  `Drainage`, `SUSCEP` (flood class).
- Raw records: **144,401**; missing values removed: **282**; after cleaning:
  **144,119**; records with a flood class: **144,013**.

## Tools and technologies

Python (pandas, NumPy, Matplotlib, Seaborn, Jupyter), SQL (MySQL 8), Excel, Power BI.

## Data cleaning

- Removed rows without a flood class and coerced numeric columns.
- Dropped duplicates (none found in the classified subset) and rows with
  unparseable numeric values.
- Documented class labels rather than inventing thresholds.

## Analysis methodology

- Notebook (`notebooks/analysis.ipynb`): EDA, class distribution, rainfall by
  class (boxplots), correlation matrix with ordinal-encoded SUSCEP, CSV export.
- SQL (`sql/analysis.sql`): distribution, rainfall summary, class comparisons and
  a Pearson correlation query.
- Power BI dashboard (`dashboards/flood_dashboard.pbix`, PDF export).

## Key findings (computed from the workbook)

- **Flood class distribution (144,013):** Moderate 38,013; High 34,359;
  Low 32,166; Very_High 23,392; No_Flood 16,083.
- **Rainfall:** mean 74.787, min 59.541, max 101.516, sd 8.892.
- **Average rainfall is almost identical across classes** (High 74.791,
  No_Flood 74.790, Very_High 74.786, Low 74.785, Moderate 74.785).
  Rainfall therefore does **not** separate the flood classes in this dataset.
- **Average slope** by class ranges only ~57.86 (Very_High) to ~58.59 (No_Flood).
- Conclusion: associations between rainfall/terrain and the provided class are
  **weak to absent**; correlation should not be read as causation.

## Visualizations

- Power BI: [`dashboards/flood_dashboard.pbix`](dashboards/flood_dashboard.pbix)
- Static export: [`dashboards/flood_dashboard.pdf`](dashboards/flood_dashboard.pdf)
- Notebook charts: class distribution, rainfall-by-class boxplot, correlation heatmap.

## Recommendations

- Document the source and method behind the `SUSCEP` classes; without it the
  labels cannot be independently reproduced.
- If the goal is prediction, collect features that actually separate classes -
  rainfall alone does not here.
- Re-run the notebook and re-validate the dashboard against the SQL output.

## Limitations

- Synthetic/GIS-derived data; not an official flood-risk map.
- Class methodology is undocumented in this repository.
- `Curvature` shows extreme values; treat with care.
- Correlation is not causation.

## Reproducing the analysis

```bash
python -m venv .venv && source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements.txt
jupyter notebook notebooks/analysis.ipynb
```

The notebook reads `../data/raw/Pluvial_Flood_Dataset_Cleaned.xlsx` and writes
`data/processed/flood_cleaned.csv` for the SQL script. Then create the table,
load the CSV, and run `sql/analysis.sql`.

## Structure

```
Rainfall-and-Flood-Analysis/
  data/raw/Pluvial_Flood_Dataset_Cleaned.xlsx + data/README.md
  data/processed/ (flood_cleaned.csv after running the notebook)
  notebooks/analysis.ipynb
  sql/analysis.sql
  dashboards/flood_dashboard.pbix + .pdf
  reports/findings.md
  README.md, requirements.txt, LICENSE
```

## Author and license

Author: Primex-hub. License: MIT (see [`LICENSE`](LICENSE)).