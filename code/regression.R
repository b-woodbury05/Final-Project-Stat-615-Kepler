

model <- glm(exoplanet ~ koi_period + koi_duration + koi_depth +
               koi_impact + koi_model_snr + koi_prad + koi_teq +
               koi_insol + koi_steff + koi_slogg + koi_srad +
               koi_kepmag,
             data = kepler_model,
             family = binomial)

summary(model)

# Model Selection - Sequential Search 
null = glm(exoplanet ~ 1, data=kepler_model, family=binomial)
full = glm(exoplanet ~., data=kepler_model, family=binomial)

step(null, scope=list(lower=null, upper = full), direction = "forward")

step(null, scope=list(lower=null, upper = full), direction = "backward")

best_model <- step(null, scope=formula(full), direction = "both")
