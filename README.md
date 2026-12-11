## A repo with code and data for Techniques in Marine Science 1 (MB5370) - R for Marine Science
# Module 2 | R for Marine Science

**MB5370 – Techniques in Marine Science**  
James Cook University  
Master of Marine Biology | Kaytlin Edwards

## Overview

Module 2 focused on the use of R in marine science, with particular attention to data preparation, descriptive statistics and scientific visualisation. Two workshops were completed; the first examined morphological differences among penguin species. The skills tearned in the penguin workshop were then applied to the second which examined the spatial variation in fish abundance across the Ross River Estuary.

## Workshop 1 | Penguin Morphology

The Palmer Penguins dataset was used to examine variation in body mass among Adélie, Chinstrap and Gentoo penguins across Biscoe, Dream and Torgersen Islands. The Data was grouped by species and island to calculate mean body mass, standard deviation (SD), standard error (SE) and sample size. Boxplots and plots of group means with error bars were produced using `ggplot2` to examine differences between groups.

### Key Findings

Gentoo penguins recorded the greatest mean body mass (5,076 g), while Adélie and Chinstrap penguins were considerably smaller. Mean body mass among Adélie penguins remained relatively consistent across all three islands, indicating little geographic variation within the dataset.

Comparing plots of standard deviation and standard error demonstrated the difference between variation among individuals and the precision of an estimated group mean.

## Workshop 2 | Estuary Fish Survey

Fish survey data was collected across four sampling sites within the Ross River Estuary, Townsville, Queensland, were cleaned and combined with site metadata, taxonomic information and environmental sensor measurements. Species names, site names and data formats were standardised before combining the datasets. The resulting master dataset contained fish catch records and corresponding measurements of salinity, temperature and turbidity. The median salinity and standard deviation were calculated for each estuarine zone. Mean daily fish catch and standard error were then calculated for each taxon to examine spatial differences in abundance.

### Key Findings

Median salinity increased from 4.99 ppt in the upstream zone to 34.02 ppt in the marine zone. Salinity remained relatively consistent within each zone, with standard deviations ranging from 0.10 to 0.39 ppt.

Differences in fish abundance were observed across the estuarine gradient!

- *Lates calcarifer* (Barramundi) recorded its greatest abundance in the upstream zone.
- *Platycephalus* spp. (Flathead) were most abundant in the marine zone.
- *Lutjanus argentimaculatus* (Mangrove Jack) and *Acanthopagrus* spp. (Bream) showed relatively little variation in abundance between zones.

The observed distribution patterns may be associated with different salinity gradients, habitat structure and species-specific environmental tolerances.



