
# Load Data
kepler <- read.csv("data/Kepler.csv")


# Data Starts with long header - This reads to the first non comment line so we can start with the data
lines <- readLines("data/kepler.csv")
first_data <- which(!startsWith(lines, "#"))[1]  
first_data

# Load the data without comments section
kepler <- read.csv("data/kepler.csv", skip = first_data - 1, stringsAsFactors = FALSE)

kepler_model <- kepler |> 
  filter(koi_disposition %in% c("CONFIRMED", "FALSE POSITIVE")) |> 
  mutate(planet = as.integer(koi_disposition == "CONFIRMED"))

# Choose Variables
log_vars_dict <- c(koi_period = "Orbital period (days)",
              koi_prad   = "Planet radius (Earth radii)",
              koi_depth  = "Transit depth (ppm)",
              koi_duration = "Transit duration (hours)",
              koi_insol  = "Insolation flux (Earth = 1)",
              koi_model_snr = "Transit model SNR")

lin_vars_dict <- c(koi_teq = "Equilibrium temp (K)",
              koi_impact = "Impact parameter",
              koi_steff = "Stellar Teff (K)",
              koi_slogg = "Stellar log g",
              koi_srad  = "Stellar radius (Solar)",
              koi_kepmag = "Kepler magnitude")

log_vars <- names(log_vars_dict)
lin_vars <- names(lin_vars_dict)

predictors <- c(log_vars, lin_vars)

kepler_model <- kepler_model |> 
  select(all_of(c(predictors, "koi_disposition"))) |> 
  # Removed NA, none of the models had more than 1% NAs so it was safe to just drop
  drop_na() |> 
  filter(koi_model_snr > 0) |> 
  mutate(across(all_of(log_vars), log))


# Outcome variable: exoplanet. 
# 0 = False Positive
# 1 = Confirmed
kepler_model <- kepler_model |> 
  filter(koi_disposition %in% c("CONFIRMED", "FALSE POSITIVE")) |> 
  mutate(exoplanet = ifelse(koi_disposition == "CONFIRMED", 1, 0)) |> 
  select(-"koi_disposition")

