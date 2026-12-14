## ----setup, include=FALSE-----------------------------------------------------
knitr::opts_chunk$set(collapse = TRUE, comment = "#>")
library(taxodist)

## ----sources------------------------------------------------------------------
taxo_sources()[, c("id", "name", "id_prefix")]

## ----resolve, eval=FALSE------------------------------------------------------
# apes <- c("Homo", "Pan", "Gorilla", "Pongo", "Hylobates")
# ott <- taxo_resolve(apes, source = "ott")
# ncbi <- taxo_resolve(apes, source = "ncbi")
# ott$id  # e.g. "ott:770309" for Homo
# 
# # Fossils are the strength of The Taxonomicon and the Paleobiology Database
# taxo_resolve(c("Tyrannosaurus", "Triceratops", "Anatotitan"), source = "pbdb")
# 
# # Prokaryotes follow the genome-based GTDB (names with the rank prefix are ids)
# taxo_resolve(c("Escherichia", "Bacillus", "Methanobrevibacter"), source = "gtdb")

## ----use, eval=FALSE----------------------------------------------------------
# distance_matrix(ott)
# taxo_tree(ncbi)
# bundle <- taxo_bundle(ott)  # the bundle records the Open Tree version

## ----compare, eval=FALSE------------------------------------------------------
# cmp <- compare_sources(
#   c("Homo", "Pan", "Mus", "Gallus", "Danio", "Drosophila", "Quercus"),
#   sources = c("taxonomicon", "ott", "ncbi")
# )
# cmp
# cmp$taxa      # status, identifier, and lineage depth in each source
# cmp$agreement # one row per pair of sources

## ----community-data-----------------------------------------------------------
lineages <- list(
  Canis   = c("Biota", "Animalia", "Chordata", "Mammalia", "Carnivora", "Canidae", "Canis"),
  Vulpes  = c("Biota", "Animalia", "Chordata", "Mammalia", "Carnivora", "Canidae", "Vulpes"),
  Felis   = c("Biota", "Animalia", "Chordata", "Mammalia", "Carnivora", "Felidae", "Felis"),
  Homo    = c("Biota", "Animalia", "Chordata", "Mammalia", "Primates", "Hominidae", "Homo"),
  Gallus  = c("Biota", "Animalia", "Chordata", "Aves", "Galliformes", "Phasianidae", "Gallus"),
  Apis    = c("Biota", "Animalia", "Arthropoda", "Insecta", "Hymenoptera", "Apidae", "Apis"),
  Bombus  = c("Biota", "Animalia", "Arthropoda", "Insecta", "Hymenoptera", "Apidae", "Bombus"),
  Quercus = c("Biota", "Plantae", "Tracheophyta", "Magnoliopsida", "Fagales", "Fagaceae", "Quercus")
)
d <- distance_matrix(taxo_from_lineages(lineages), metric = "path", progress = FALSE)

comm <- rbind(
  forest  = c(Canis = 1, Vulpes = 0, Felis = 1, Homo = 0, Gallus = 1, Apis = 0, Bombus = 1, Quercus = 1),
  meadow  = c(Canis = 0, Vulpes = 1, Felis = 0, Homo = 0, Gallus = 0, Apis = 1, Bombus = 0, Quercus = 0),
  village = c(Canis = 1, Vulpes = 0, Felis = 1, Homo = 1, Gallus = 1, Apis = 1, Bombus = 0, Quercus = 0)
)

## ----dissimilarity------------------------------------------------------------
taxo_dissimilarity(comm, d)
taxo_dissimilarity(comm, d, index = "theta_plus")

## ----ses----------------------------------------------------------------------
set.seed(1)
taxo_ses(comm, d, n_iter = 499)
taxo_ses(comm, d, index = "mntd", n_iter = 499)

