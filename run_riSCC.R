# Load data 
data = read.csv('data/example.csv')
years = 5 # Prediction horizon in years used for prediction
results_path = paste0('results/predictions_', years, '_years.csv')

# Process factors
factor_levels <- list(
  gender = c("0", "1"),
  immunosuppressed_clean = c("0", "1"),
  diff_cat_clean = c("0", "1", "2"),
  head_or_neck = c("0", "1"),
  lvi = c("0", "1"),
  pni_binary = c("0", "1"),
  initial_recurrent = c("0", "1"),
  depth_3way = c("0", "1", "2"),
  excision_type = c("0", "1", "2")
)

for (f in names(factor_levels)) {
  if (f %in% names(data)) {
    data[[f]] <- factor(data[[f]], levels = factor_levels[[f]])
  }
}

# Cap diameter at 30
data$diameter_clean <- pmin(data$diameter_clean, 30)
# Cap age at 100 and floor at 18
data$age_clean <- pmax(pmin(data$age_clean, 100), 18)

results = list()
for (outcome in c('lr', 'itm', 'nm', 'dm', 'dsd')) {
    model_file = paste0('models/treat_', outcome, '_model_iptwfg.rds')

    # Load saved model
    model_fg = readRDS(file = model_file)
    model_cox = readRDS(file = gsub('iptwfg', 'iptwcox', model_file))
    model_cox$weights = 1
    model_cox$var = model_cox$naive.var
    model_cox$naive.var = NULL

    treatment = c('Mohs/PDMA', 'Other', 'WLE')
    results[[outcome]] = list()
    for (value in seq_along(treatment)){
        data[['excision_type']] <- factor(value - 1, levels = factor_levels[['excision_type']])

        # Confinterval using Cox
        library(riskRegression)
        risk = predictCox(model_cox, newdata = data, times = c(years * 365), se = TRUE)
        conf = confint(risk, level = 0.95)

        # Predict using Fine-Gray
        library(prodlim)
        cif = predict(model_fg, data, c(years * 365), cause = 1)
        results[[outcome]][[treatment[value]]] = list('upper' = pmin(1, cif + 1.96 * conf$survival.se), 'lower' = pmax(0, cif - 1.96 * conf$survival.se), 
                                                      'cif' = cif, 'row_no' = seq_len(nrow(data)))
    }
}
print(results)

results_df <- do.call(rbind, lapply(names(results), function(outcome) {
  do.call(rbind, lapply(names(results[[outcome]]), function(treatment) {
    data.frame(row_no = results[[outcome]][[treatment]]$row_no,
              outcome = outcome,
               treatment = treatment,
               upper = results[[outcome]][[treatment]]$upper,
               lower = results[[outcome]][[treatment]]$lower,
               cif = results[[outcome]][[treatment]]$cif)
  }))
}))

# Save as CSV
dir.create(dirname(results_path), recursive = TRUE, showWarnings = FALSE)
write.csv(results_df, file = results_path, row.names = FALSE)