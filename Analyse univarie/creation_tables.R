library(dplyr)


# La question : est-ce que l'élève de primaires a été absent plus de trois mois d'affilés
pisast260 <- select(pisaFR, ST260Q01JA)
summarise(pisast260)
table(pisast260)
summary(pisast260)


#calcul du nombre total de reponse, puis de la proportion d'éleve pas/ 1 fois / plusieurs fois absents
nb_rep <- count(pisast260)
absM1 <- pisaFR %>%
  filter(ST260Q01JA == 1| #tableau avec les gnes jamais absent 3 mois
         ST260Q02JA == 1|
         ST260Q03JA == 1
  )

absM2 <- pisaFR %>%
  filter(ST260Q01JA == 2 |         # tableau avec les gens absent 1 fois 3 mois
         ST260Q01JA == 2 |
         ST260Q01JA == 2
  )

absM3 <- pisaFR %>%                 #tableau avec les gens absents plusieurs fois 3 mois
  filter(ST260Q01JA == 3|
         ST260Q01JA == 3|
         ST260Q01JA == 3
  )

nb_absM1 <- as.integer(count(abs1))            #le nombre de personnes

nb_absM2 <-  as.integer(count(abs2))

nb_absM3 <-  as.integer(count(abs3))

ratio1 <- nb_abs1/6770

ratio2 <- nb_abs2/6770

ratio3 <- nb_abs3/6770

# reponse a question ST062Q01TA

absW1 <- pisaFR %>%
  filter(ST062Q01TA == 1)

absW2 <- pisaFR %>%
  filter(ST062Q01TA == 2)

absW3 <- pisaFR %>%
  filter(ST062Q01TA > 2)


eleves_pas_asbent <- pisaFR %>%   # table des élèves pas absent, peut servire pour chercher leur caracteristique a eux et pas aux absents par opposition
  filter( (ST062Q01TA == 1 & ST260Q01JA == 1) |
          (ST062Q01TA == 1 & ST260Q02JA == 1) |
          (ST062Q01TA == 1 & ST260Q03JA == 1)
      )

eleves_absent <- pisaFR %>%   #table des élèves qui on louper plusieurs classes ou jours de cours et on été absent 3 mois au moin une fois 
  filter( (ST062Q01TA > 2 & ST260Q01JA > 1) |
            (ST062Q02TA > 3 & ST260Q01JA > 1) |
            (ST062Q01TA > 2 & ST260Q02JA > 1) |   # on peut débattre sur >2 ou >3
            (ST062Q02TA > 3 & ST260Q02JA > 1) |   #les "NA" ne sont pas retenue ici
            (ST062Q01TA > 2 & ST260Q03JA > 1) |   # les cas " extreme d'abscence "
            (ST062Q02TA > 3 & ST260Q03JA > 1)
  )
                              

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