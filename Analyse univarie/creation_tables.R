library(dplyr)


# La question : est-ce que l'élève de primaires a été absent plus de trois mois d'affilés
pisast260 <- select(pisaFR, ST260Q01JA)
summarise(pisast260)
table(pisast260, useNA = 'ifany') #on prend en compte les NA uniquement s'il y en a
summary(pisast260)

pisatest <- select(pisaFR, ST260Q01JA,ST260Q02JA,ST260Q03JA)
#calcul du nombre total de reponse, puis de la proportion d'éleve pas/ 1 fois / plusieurs fois absents
nb_rep <- nrow(pisaFR)
nb_rep
absM1 <- pisaFR %>%
  filter(ST260Q01JA == 1| #tableau avec les gens jamais absent 3 mois
         ST260Q02JA == 1|
         ST260Q03JA == 1
  )

absM2 <- pisaFR %>%
  filter(ST260Q01JA == 2 |    # tableau avec les gens absent 1 fois 3 mois
         ST260Q02JA == 2 |
         ST260Q03JA == 2
  )

absM3 <- pisaFR %>%           #tableau avec les gens absents plusieurs fois 3 mois
  filter(ST260Q01JA == 3|
         ST260Q02JA == 3|
         ST260Q03JA == 3
  )

nb_absM1 <- nrow(absM1)            #le nombre de personnes
nb_absM1
nb_absM2 <- nrow(absM2)
nb_absM2
nb_absM3 <- nrow(absM3)
nb_absM3

 #part de 1, 2 et 3 parmi les réponses non manquantes de Q1 
valides_q01 <- sum(!is.na(pisaFR$ST260Q01JA))
ratio1_q01 <- sum(pisaFR$ST260Q01JA == 1, na.rm = TRUE) / valides_q01
ratio2_q01 <- sum(pisaFR$ST260Q01JA == 2, na.rm = TRUE) / valides_q01
ratio3_q01 <- sum(pisaFR$ST260Q01JA == 3, na.rm = TRUE) / valides_q01
#pareil pour Q2
valides_q02 <- sum(!is.na(pisaFR$ST260Q02JA))
ratio1_q02 <- sum(pisaFR$ST260Q02JA == 1, na.rm = TRUE) / valides_q02
ratio2_q02 <- sum(pisaFR$ST260Q02JA == 2, na.rm = TRUE) / valides_q02
ratio3_q02 <- sum(pisaFR$ST260Q02JA == 3, na.rm = TRUE) / valides_q02
#pareil pour Q3
valides_q03 <- sum(!is.na(pisaFR$ST260Q03JA))
ratio1_q03 <- sum(pisaFR$ST260Q03JA == 1, na.rm = TRUE) / valides_q03
ratio2_q03 <- sum(pisaFR$ST260Q03JA == 2, na.rm = TRUE) / valides_q03
ratio3_q03 <- sum(pisaFR$ST260Q03JA == 3, na.rm = TRUE) / valides_q03



# reponse a question ST062Q01TA

absW1 <- pisaFR %>%
  filter(ST062Q01TA == 1)

absW2 <- pisaFR %>%
  filter(ST062Q01TA == 2)

absW3 <- pisaFR %>%
  filter(ST062Q01TA > 2)


eleves_pas_absent <- pisaFR %>%   # table des élèves pas absent, peut servire pour chercher leur caracteristique a eux et pas aux absents par opposition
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

#### Lier les questions / récidive

pisa_abs <- pisaFR %>% 
  mutate(
    nb_cycles_abs = rowSums(across(c(ST260Q01JA, ST260Q02JA, ST260Q03JA),
                                             ~ .x >= 2), na.rm = TRUE), 
    # Nombre de cycles avec au moins une absence de 3 mois (2 ou 3)
    #~ : pour chacune des 3 colonnes...
    
    # Si les 3 questions sont NA, on met NA (sinon 0 serait faux)
    nb_cycles_abs = if_else(
      is.na(ST260Q01JA) & is.na(ST260Q02JA) & is.na(ST260Q03JA),
      NA_real_, nb_cycles_abs
    ),
    # Profil simple par élève
    profil = case_when(
      is.na(nb_cycles_abs) ~ "Non renseigné",
      nb_cycles_abs == 0   ~ "Jamais absent 3 mois",
      nb_cycles_abs == 1   ~ "1 seul cycle",
      nb_cycles_abs >= 2   ~ "Récidive (2 ou 3 cycles)"
    )
  )
pisa_abs %>%
  count(profil) %>%
  mutate(part_pct = round(100 * n / sum(n), 1))
