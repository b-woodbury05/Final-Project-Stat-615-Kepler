
# Extract coefficients and confidence intervals
coef_data <- tidy(model, conf.int = TRUE) |>
  filter(term != "(Intercept)") |>
  mutate(
    predictor = term,
    odds_ratio = exp(estimate),
    lower = exp(conf.low),
    upper = exp(conf.high)
  )

# Create plot
ggplot(coef_data, aes(x = reorder(predictor, odds_ratio),
                      y = odds_ratio)) +
  geom_point(size = 3, color = "steelblue") +
  coord_flip() +
  labs(
    title = "Predictors of Exoplanet Confirmation",
    x = "Predictor",
    y = "Odds Ratio"
  ) +
  theme_bw()

library(broom)
library(tidyverse)

# Standardize predictors
kepler_scaled <- kepler_model |>
  mutate(across(all_of(predictors), ~ as.numeric(scale(.x))))

# Refit the full model using standardized predictors
model_scaled <- glm(formula(model),
                    data = kepler_scaled,
                    family = binomial)

# Extract coefficients
coef_data <- tidy(best_model, conf.int = TRUE) |>
  filter(term != "(Intercept)")

# Plot
ggplot(coef_data, aes(x = reorder(term, estimate),
                      y = estimate)) +
  geom_point(size = 3, color = "steelblue") +
  geom_errorbar(aes(ymin = conf.low, ymax = conf.high),
                width = 0.2) +
  geom_hline(yintercept = 0, linetype = "dashed",
             color = "red") +
  coord_flip() +
  labs(
    title = "Predictors of Exoplanet Confirmation",
    x = "Predictor",
    y = "Estimated Effect (Log-Odds)"
  ) +
  theme_minimal()
