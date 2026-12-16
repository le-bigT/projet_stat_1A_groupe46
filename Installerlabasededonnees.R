library(aws.s3)

bucket <- "kiko"   # nom de votre bucket, visible dans "Mes fichiers"

pisa <- s3read_using(
  FUN    = readRDS,
  object = "Projet stat/stu_qqq.rds",  # chemin dans le bucket
  bucket = bucket,
  opts   = list(region = "")
)
