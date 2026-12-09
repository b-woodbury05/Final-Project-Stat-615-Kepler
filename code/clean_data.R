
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
predictors <- c("koi_period", "koi_duration", "koi_depth", "koi_impact",
            "koi_model_snr", "koi_prad", "koi_teq", "koi_insol",
            "koi_steff", "koi_slogg", "koi_srad", "koi_kepmag")

kepler_model <- kepler_model |> 
  select(all_of(c(predictors, "koi_disposition"))) |> 
  # Removed NA, none of the models had more than 1% NAs so it was safe to just drop
  drop_na()


# Outcome variable: exoplanet. 
# 0 = False Positive
# 1 = Confirmed
kepler_model <- kepler_model |> 
  filter(koi_disposition %in% c("CONFIRMED", "FALSE POSITIVE")) |> 
  mutate(exoplanet = ifelse(koi_disposition == "CONFIRMED", 1, 0)) |> 
  select(-"koi_disposition")