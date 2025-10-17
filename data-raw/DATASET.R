# Code to prepare `cox_outcome_models` and `fg_outcome_models` internal datasets

cox_outcome_models <- list(
  dm = readRDS('inst/extdata/treat_dm_model_iptwcox.rds'),
  dsd = readRDS('inst/extdata/treat_dsd_model_iptwcox.rds'),
  itm = readRDS('inst/extdata/treat_itm_model_iptwcox.rds'),
  lr = readRDS('inst/extdata/treat_lr_model_iptwcox.rds'),
  nm = readRDS('inst/extdata/treat_nm_model_iptwcox.rds')
)


fg_outcome_models <- list(
  dm = readRDS('inst/extdata/treat_dm_model_iptwfg.rds'),
  dsd = readRDS('inst/extdata/treat_dsd_model_iptwfg.rds'),
  itm = readRDS('inst/extdata/treat_itm_model_iptwfg.rds'),
  lr = readRDS('inst/extdata/treat_lr_model_iptwfg.rds'),
  nm = readRDS('inst/extdata/treat_nm_model_iptwfg.rds')
)


usethis::use_data(
  cox_outcome_models,
  fg_outcome_models,
  internal=TRUE,
  overwrite = TRUE
)