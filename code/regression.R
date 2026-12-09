

# Model Selection - Sequential Search 
null = glm(exoplanet ~ 1, data=kepler_model, family=binomial)
full = glm(exoplanet ~., data=kepler_model, family=binomial)

forward_model<- step(null, scope=list(lower=null, upper = full), direction = "forward")

backward_model <- step(full, scope=list(lower=null, upper = full), direction = "backward")

best_model <- step(null, scope=formula(full), direction = "both")

summary(null)
summary(full)
summary(best_model)
summary(forward_model)
summary(backward_model)


kepler_red <- kepler_model |> 
  select(-c("koi_insol", "koi_kepmag"))

reduced_model <- glm(exoplanet ~ ., data=kepler_red, family=binomial)
summary(reduced_model)

null = glm(exoplanet ~ 1, data=kepler_red, family=binomial)
full = glm(exoplanet ~., data=kepler_red, family=binomial)
backward_model <- step(full, scope=list(lower=null, upper = full), direction = "backward")
summary(backward_model)
