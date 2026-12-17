library(dplyr)


# La question : est-ce que l'élève de primaires a été absent plus de trois mois d'affilés
pisast260 <- select(pisaFR, ST260Q01JA)
summarise(pisast260)
table(pisast260)
summary(pisast260)
# 1er problème : la médiane/la moyenne n'ont pas vraiment de sens. 
count(pisast260)

## Recherche de la proportion de réponse 1 parmi toutes les réponses (aidé par claude ia)
mean(pisaFR$ST260Q01JA == 1, na.rm = TRUE)         # part de 1, en proportion
100 * mean(pisaFR$ST260Q01JA == 1, na.rm = TRUE)

# Idem pour la réponse 2
mean(pisaFR$ST260Q01JA == 2, na.rm = TRUE)         # part de 2, en proportion
100 * mean(pisaFR$ST260Q01JA == 2, na.rm = TRUE)

# Idem pour la réponse 3
mean(pisaFR$ST260Q01JA == 3, na.rm = TRUE)         # part de 3, en proportion
100 * mean(pisaFR$ST260Q01JA == 3, na.rm = TRUE)

###### Question ST260Q02JA
## Recherche de la proportion de réponse 1 parmi toutes les réponses, même question mais pour les collégiens 
mean(pisaFR$ST260Q02JA == 1, na.rm = TRUE)         # part de 1, en proportion
100 * mean(pisaFR$ST260Q02JA == 1, na.rm = TRUE)

# Idem pour la réponse 2
mean(pisaFR$ST260Q02JA == 2, na.rm = TRUE)         # part de 2, en proportion
100 * mean(pisaFR$ST260Q02JA == 2, na.rm = TRUE)

# Idem pour la réponse 3
mean(pisaFR$ST260Q02JA == 3, na.rm = TRUE)         # part de 3, en proportion
100 * mean(pisaFR$ST260Q02JA == 3, na.rm = TRUE)

###### question ST260Q03JA
## Recherche de la proportion de réponse 1 parmi toutes les réponses pour les lycéens
mean(pisaFR$ST260Q03JA == 1, na.rm = TRUE)         # part de 1, en proportion
100 * mean(pisaFR$ST260Q03JA == 1, na.rm = TRUE)

# Idem pour la réponse 2
mean(pisaFR$ST260Q03JA == 2, na.rm = TRUE)         # part de 2, en proportion
100 * mean(pisaFR$ST260Q03JA == 2, na.rm = TRUE)

# Idem pour la réponse 3
mean(pisaFR$ST260Q03JA == 3, na.rm = TRUE)         # part de 3, en proportion
100 * mean(pisaFR$ST260Q03JA == 3, na.rm = TRUE)