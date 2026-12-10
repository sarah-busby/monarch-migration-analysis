# Monarch Migration Analysis

This repository analyzes shifting trends in eastern monarch migration patterns over time. It specifically explores temperature's affect on migration timing in the context of community science collected data.

**Author:** Sarah Busby
**Last Updated:** December 9th 2026
**Link to blog post:** https://sarah-busby.github.io/monarch-migration-analysis/reports/monarch-analysis.html

## Repository structure

```         
.
├── README.md
├── _quarto.yml
├── images/     # Thumbnail
├── docs/       # Rendered blog post, published with GitHub Pages
├── output/     # Cleaned data and other intermediate files
├── R/          # R scripts with function definitions
├── reports/    
|   └── monarch-analysis.qmd # Main analysis
└── .gitignore/
    └── data/   # Raw input data and metadata
```

## Data Access

The community science monarch migration data is collected through [Journey North](https://journeynorth.org/). The published data package of observations from 1996-2020 is hosted on the [Environmental Data Initiative (EDI)](https://portal.edirepository.org/nis/home.jsp). Data download and metadata can be found [here](https://portal.edirepository.org/nis/mapbrowse?packageid=edi.949.1). The raw Cape May Monarch Survey Data from Culbertson et al. 2021 can be downloaded [here](https://data.mendeley.com/datasets/x33js8jt4t/1) through Mendeley Data. Northeast average temperature data was retrieved through NOAA's Regional Time Series Climate Modeling website available [here](https://www.ncei.noaa.gov/access/monitoring/climate-at-a-glance/regional/time-series/101/tavg/2/10/1992-2020).

## Analysis and Rendering

The main analysis can be found in `reports/monarch-analysis.qmd`. It is rendered as a blog post in `docs/` and published through GitHub Pages.

## Data Citations

Culbertson, Katherine (2021), “Cape May Monarch Survey Data”, Mendeley Data, V1, doi: 10.17632/x33js8jt4t.1

NOAA National Centers for Environmental information, Climate at a Glance: Regional Time Series, published November 2026, retrieved on November 29, 2026 from https://www.ncei.noaa.gov/access/monitoring/climate-at-a-glance/regional/time-series

Sheehan, N. and L. Weber-Grullon. 2021. Journey North - Monarch Butterfly and Milkweed observations by volunteer community scientists across Central and North America (1996-2020) ver 1. Environmental Data Initiative. https://doi.org/10.6073/pasta/f7d7bef57f94b33b8a18a26954252412 (Accessed 2026-11-29).

## References

Culbertson, Katherine A., Mark S. Garland, Richard K. Walton, Louise Zemaitis, and Victoria M. Pocius. 2021. “Long‐term Monitoring Indicates Shifting Fall Migration Timing in Monarch Butterflies (Danaus Plexippus).” Global Change Biology 28 (3): 727–38. https://doi.org/10.1111/gcb.15957.

United States Department of Agriculture. n.d. Monarch Butterfly Migration and Overwintering. Https://www.fs.usda.gov/wildflowers/pollinators/Monarch_Butterfly/migration/index.shtml.