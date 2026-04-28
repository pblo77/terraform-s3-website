# El modulo necesita saber en que region esta trabajando para que la URL quede bien.
variable "region" {
  description = "Region AWS donde vive el bucket"
  type        = string
}

# Nombre del bucket que voy a crear dentro del modulo
variable "bucket_name" {
  description = "Nombre del bucket s3"
  type        = string
}

# El owner para ponerlo en tags de cada recurso del modulo
variable "owner" {
  description = "responsable del recurso"
  type        = string
}