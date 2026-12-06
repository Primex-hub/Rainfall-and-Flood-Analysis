# Dataset

`raw/Pluvial_Flood_Dataset_Cleaned.xlsx` - cleaned pluvial-flood dataset.

## Size

Raw records 144,401; missing removed 282; after cleaning 144,119; with a flood
class 144,013.

## Columns

X, Y, Slope, FA (flow accumulation), Curvature, Aspect, TWI, Rainfall, Drainage,
SUSCEP (flood susceptibility class: No_Flood, Low, Moderate, High, Very_High).

## Provenance and caveats

- The data is **synthetic/GIS-derived**, not an official flood map.
- The `SUSCEP` classes are **provided by the dataset**; the classification method
  and thresholds are **not documented here** and are not re-defined by this project.
- `Curvature` contains extreme values; interpret carefully.

No personally identifiable information is present.

## License

Same as the project (MIT).