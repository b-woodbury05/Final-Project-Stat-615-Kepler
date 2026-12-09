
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
  geom_errorbar(aes(ymin = lower, ymax = upper))+
  coord_flip() +
  labs(
    title = "Predictors of Exoplanet Confirmation",
    x = "Predictor",
    y = "Odds Ratio"
  ) +
  theme_bw()
