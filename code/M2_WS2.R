# Module 2 - Workshop 2
# Advanced Data Wrangling: Extracting Ecological Signals from Noisy Systems

# Load Packages
library(tidyverse)


# Section 2.4 - Lengthening datasets using pivot longer

# Create the example dataset
df <- tribble(
  ~id, ~bp1, ~bp2,
  "A", 100, 120,
  "B", 140, 115,
  "C", 120, 125
)

# Make the dataset longer (compressing data into more rows)
df |>
  pivot_longer(
    cols = bp1:bp2,
    names_to = "measurement",
    values_to = "value"
  )

# Section 2.5 - Widening datasets using pivot wider

# Create a small example dataset in LONG format
df <- tribble(
  ~id, ~measurement, ~value,
  "A", "bp1", 100,
  "B", "bp1", 140,
  "B", "bp2", 115,
  "A", "bp2", 120,
  "A", "bp3", 105
)


# Make the dataset wider (compressing data into more columns)
df |> 
  pivot_wider(
    names_from = measurement,
    values_from = value
  )

# id_cols tells R which column identifies each observation
df |>
  pivot_wider(
    id_cols = id,
    names_from = measurement,
    values_from = value
  )

# Section 2.6 - Pivoting exercises using Palmer Penguins

# Load the Palmer Penguins package
library(palmerpenguins)

# Create a long version of the penguins dataset
penguins_long <- penguins |>
  pivot_longer(
    cols = c(bill_length_mm, bill_depth_mm, flipper_length_mm, body_mass_g),
    names_to = "measurement_type",
    values_to = "value"
  )

# View the result
head(penguins_long)

# Plot the distributions of the penguin measurements
penguins_long |>
  drop_na(value) |>
  ggplot(aes(x = value, fill = species)) +
  geom_histogram(bins = 30, alpha = 0.7, colour = "black") +
  facet_wrap(~ measurement_type, scales = "free_x") +
  theme_minimal() +
  labs(
    title = "Morphometric distributions across penguin species",
    x = "Measurement value",
    y = "Frequency"
  )


# Calculate mean body mass for each species on each island
mass_summary <- penguins |>
  drop_na(body_mass_g) |>
  group_by(species, island) |>
  summarise(mean_mass = mean(body_mass_g))

# View the result
head(mass_summary)

# Make the body mass summary wider
mass_matrix <- mass_summary |>
  pivot_wider(
    names_from = island,
    values_from = mean_mass
  )

# View the result
head(mass_matrix)

# Section 2.7 - Separating and uniting data tables

# Look at table3 before separating it
table3

# Separate rate into cases and population
table3 |>
  separate(
    rate,
    into = c("cases", "population")
  )

# Separate rate AND convert the new columns to numbers
table3 |>
  separate(
    rate,
    into = c("cases", "population"),
    convert = TRUE
  )

# Split the year into century and year
table3 |>
  separate(
    year,
    into = c("century", "year"),
    sep = 2
  )

# Separate the year and save the result as table5
table5 <- table3 |>
  separate(
    year,
    into = c("century", "year"),
    sep = 2
  )

# Unite century and year back into one column
table5 |>
  unite(
    new,
    century,
    year
  )

# Unite century and year with no separator (_)
table5 |>
  unite(
    new,
    century,
    year,
    sep = ""
  )

# Section 2.8 - Wrangling strings and dates

# Create a messy dataset of field site names
messy_sites <- tibble(
  site_id = c(
    "Nelly Bay",
    "nelly_bay",
    "NELLY BAY",
    " Geoffrey_Bay ",
    "geoffrey bay"
  )
)

# View the messy dataset
messy_sites

# Clean and standardise site names
clean_sites <- messy_sites |>
  mutate(
    site_clean = str_to_lower(site_id), # Convert to lowercase
    site_clean = str_replace_all(site_clean, pattern = " ", replacement = "_"),      # Remove spaces and replace with underscores
    site_clean = str_trim(site_clean) # Remove extra whitespace from the beginning or end
  )

# View the cleaned dataset
print(clean_sites)

# Load the lubridate package for working with dates and times
library(lubridate)

# Convert different date formats into dates R understands
date_1 <- dmy("25/12/2026")
date_2 <- ymd("2026-12-25")

# Check whether R recognizes them as the same date
date_1 == date_2


# Create example marine sensor data with timestamps
sensor_data <- tibble(
  raw_time = c(
    "14-05-2026 08:30:00",
    "14-05-2026 08:45:00",
    "14-05-2026 09:00:00"
  ),
  temperature = c(24.5, 24.6, 24.4)
)

# Convert the text timestamps into real date-time values
sensor_clean <- sensor_data |>
  mutate(
    true_time = dmy_hms(raw_time)
  )

# View the result
print(sensor_clean)

# Section 2.9 - Relational data: Joining tables

# Table 1: Biological observation data
observations <- tibble(
  site_code = c("NB", "GB", "MI", "NB", "HB"),
  species = c("Trout", "Snapper", "Trout", "Cod", "Trout"),
  count = c(5, 2, 1, 3, 8)
)

# Table 2: Spatial metadata
site_metadata <- tibble(
  site_code = c("NB", "GB", "MI", "RP", "WP"),
  zone = c(
    "Marine National Park",
    "Conservation Park",
    "Habitat Protection",
    "General Use",
    "Other Use"
  ),
  lat = c(-19.16, -19.15, -19.14, -19.12, -19.11)
)

# Join the site metadata onto the biological observations
joined_data <- observations |>
  left_join(
    site_metadata,
    by = join_by(site_code)
  )

# View the joined dataset
print(joined_data)

# Keep only observations that have matching site metadata
matched_data <- observations |>
  inner_join(
    site_metadata,
    by = join_by(site_code)
  )

# View the result
glimpse(matched_data)
print(matched_data)

# Find observations that are missing from the metadata table
missing_context <- observations |>
  anti_join(
    site_metadata,
    by = join_by(site_code)
  )

# View the unmatched observations
print(missing_context)

# Section 2.10 - Handling missing values

# Create example temperature data with a legacy error code
temp_data <- tibble(
  site = c("Reef_A", "Reef_B", "Reef_C"),
  temperature = c(27.4, -999, 28.1)
)

# Convert -999 into a proper NA
temp_clean <- temp_data |>
  mutate(
    temperature = na_if(temperature, -999)
  )

# View the cleaned data
print(temp_clean)

# Create example shark count data
shark_counts <- tibble(
  site = c("Reef_A", "Reef_B", "Reef_C"),
  shark_count = c(3, NA, 5)
)

# Replace NA with 0
shark_fixed <- shark_counts |>
  mutate(
    shark_count = coalesce(shark_count, 0)
  )

# View the result
print(shark_fixed)

# Create example shark count data
shark_counts <- tibble(
  site = c("Reef_A", "Reef_B", "Reef_C"),
  shark_count = c(3, NA, 5)
)

# Replace NA with 0
shark_fixed <- shark_counts |>
  mutate(
    shark_count = coalesce(shark_count, 0)
  )

# View the result
print(shark_fixed)

# Create example CPUE data
cpue_data <- tibble(
  site = c("Bay_1", "Bay_2"),
  catch = c(10, 0),
  effort_hours = c(2, 0)
)

# Calculate CPUE (catch / effort)
cpue_calc <- cpue_data |>
  mutate(
    cpue = catch / effort_hours
  )

# View the result
print(cpue_calc)

# Create raw catch data
raw_catch <- tibble(
  site = c("Reef_1", "Reef_1", "Reef_2"),
  species = c("Pmaculatus", "Pleopardus", "Pmaculatus"),
  count = c(5, 2, 8)
)

# View the original data
print(raw_catch)

# Add all missing site x species combinations
catch_complete <- raw_catch |>
  complete(
    site,
    species,
    fill = list(count = 0)
  )

# View the completed dataset
print(catch_complete)

# Remove rows where temperature is missing
temp_complete_cases <- temp_clean |>
  drop_na(temperature)

# View the result
print(temp_complete_cases)

# Section 2.11 - Practical Exercises: Penguins, Pivots, and Joining Data

# Exercise 1 - Cleaning the messy metadata

# Make sure packages are loaded
library(tidyverse)
library(palmerpenguins)

# Create the messy island metadata
island_metadata <- tibble(
  island_name = c("biscoe", "Dream ", "Torgersen"),
  station_install = c("15/01/2003", "22-03-2004", "05/11/2001"),
  latitude = c(-64.81, -64.73, -64.76)
)

# View the messy metadata
print(island_metadata)

# Clean the island names
clean_metadata <- island_metadata |>
  mutate(
    island_name = str_trim(island_name),
    island_name = str_to_title(island_name)
  )

# View the cleaned metadata
print(clean_metadata)

# Convert station installation dates into proper Date values
clean_metadata <- clean_metadata |>
  mutate(
    station_install = dmy(station_install)
  )

# View the cleaned metadata
print(clean_metadata)

# Exercise 2 - The Relational Join

# Attach the cleaned island metadata to the penguins dataset
penguins_spatial <- penguins |>
  left_join(
    clean_metadata,
    by = join_by(island == island_name)
  )

# Check that the join worked
head(penguins_spatial)

# Exercise 3 - The Wide Summary Matrix

# Remove penguins that are missing body mass measurements
penguin_mass <- penguins_spatial |>
  drop_na(body_mass_g)

# View the result
glimpse(penguin_mass)

# Calculate maximum body mass for each species on each island
mass_summary <- penguin_mass |>
  group_by(species, island) |>
  summarise(
    max_mass = max(body_mass_g)
  )

# View the summary
print(mass_summary)


# Convert the mass summary into a wide table
mass_wide <- mass_summary |>
  pivot_wider(
    names_from = island,
    values_from = max_mass
  )

# View the final wide summary
print(mass_wide)











