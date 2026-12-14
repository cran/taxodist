## ----setup, include=FALSE-----------------------------------------------------
knitr::opts_chunk$set(collapse = TRUE, comment = "#>")
library(taxodist)

## ----clean--------------------------------------------------------------------
taxo_clean_names(c(
  "Panthera leo (Linnaeus, 1758)", "Quercus robur L.", "Carex sp.",
  "Rana cf. temporaria", "homo_sapiens", "Salix alba var. vitellina"
))

## ----fuzzy, eval=FALSE--------------------------------------------------------
# res <- taxo_resolve(c("Homo sapiem", "Panthera leoo"), source = "gbif", fuzzy = TRUE)
# attr(res, "fuzzy")

## ----checklists, eval=FALSE---------------------------------------------------
# taxo_checklists("fungorum")
# options(taxodist.col_dataset = "unite")   # DNA-based fungal species
# taxo_resolve("Amanita muscaria", source = "col")

