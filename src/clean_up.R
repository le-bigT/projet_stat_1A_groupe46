library(dplyr)
library(janitor)

#garder que les résultats d'étudiants français, et retirer les colonnes inutiles 

pisaFR <- pisa %>%
  filter(CNT == "FRA")

pisaFR <- remove_constant(pisaFR, na.rm = TRUE, quiet = FALSE)



