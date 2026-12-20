library(aws.s3)

#<<<<<<< HEAD
bucket <- "thebigt"   # nom de votre bucket, visible dans "Mes fichiers"

pisa <- s3read_using(
  FUN    = readRDS,
  object = "diffusion/projet/input/stu_qqq.rds",  # chemin dans le bucket
)
#=======
bucket <- "thebigt"

pisa <- s3read_using(
  FUN    = readRDS,
  object = "diffusion/projet/input/stu_qqq.rds",
#>>>>>>> 2dffdb2e645706eadcde74da2275c2d3ed13f0f6
  bucket = bucket,
  opts   = list(region = "")
)
