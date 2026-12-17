library(dplyr)


# La question : est-ce que l'élève de primaires a été absent plus de trois mois d'affilés
pisast260 <- select(pisaFR, ST260Q01JA)
summarise(pisast260)
table(pisast260)
summary(pisast260)
# 1er problème : la médiane/la moyenne n'ont pas vraiment de sens. 
count(pisast260)
