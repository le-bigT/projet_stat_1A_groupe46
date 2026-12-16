library(aws.s3)

bucket <- "thebigt"

pisa <- s3read_using(
  FUN    = readRDS,
  object = "diffusion/projet/input/stu_qqq.rds",
  bucket = bucket,
  opts   = list(region = "")
)
