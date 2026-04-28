# Declaro la region donde se desplegará la infra.
variable "region" {
  description = "Region AWS donde se desplegará el proyecto"
  type        = string
}

# Nombre base del bucket. se usa como variable ya que debe ser unico.
variable "bucket_name" {
  description = "Nombre unico del bucket s3"
  type        = string
}

# Mi nombre como dueño del recurso, va directo al tag Owner.
variable "owner" {
  description = "Nombre del responsable del proyecto"
  type        = string
}