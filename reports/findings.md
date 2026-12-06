# Rainfall and Flood - Findings

From `data/raw/Pluvial_Flood_Dataset_Cleaned.xlsx` (synthetic/GIS-derived).

## Records

Raw 144,401 | missing removed 282 | cleaned 144,119 | classified 144,013.

## Flood class distribution

| SUSCEP     | Records |
|------------|--------:|
| Moderate   |  38,013 |
| High       |  34,359 |
| Low        |  32,166 |
| Very_High  |  23,392 |
| No_Flood   |  16,083 |

## Rainfall

Mean 74.787 | Min 59.541 | Max 101.516 | SD 8.892.

## Rainfall by class (average)

High 74.791 | No_Flood 74.790 | Very_High 74.786 | Low 74.785 | Moderate 74.785.

The averages are effectively identical across classes: rainfall does not separate
the provided flood-susceptibility classes.

## Slope by class (average)

Very_High 57.86 | High 57.95 | Low 58.22 | Moderate 58.39 | No_Flood 58.59.
Differences are small.

## Interpretation and limitations

- Associations are weak/absent; correlation is not causation.
- Class methodology is undocumented in this repository - do not infer thresholds.
- Data is synthetic/GIS-derived; treat as a method demonstration.