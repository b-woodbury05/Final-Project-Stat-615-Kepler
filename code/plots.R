

# Standardize predictors
kepler_scaled <- kepler_model |>
  mutate(across(all_of(predictors), ~ as.numeric(scale(.x))))

# Refit the backward model 
model_scaled <- glm(formula(backward_model),
                    data = kepler_scaled,
                    family = binomial)
summary(model_scaled)

# Extract coefficients
coef_data <- tidy(model_scaled, conf.int = TRUE) |>
  filter(term != "(Intercept)")

# Plot
ggplot(coef_data, 
       aes(x = reorder(term, estimate),
                      y = estimate)) +
  geom_point(size = 3, color = "steelblue") +
  geom_errorbar(aes(ymin = conf.low, ymax = conf.high),
                width = 0.2) +
  geom_hline(yintercept = 0, 
             linetype = "dashed",
             color = "red") +
  coord_flip() +
  labs(
    title = "Predictors of Exoplanet Confirmation",
    x = "Predictor",
    y = "Estimated Effect (Log-Odds)"
  ) +
  theme_minimal()
