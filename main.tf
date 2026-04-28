# reglas base que se debe cumplir en el entorno
terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = {
      source = "hashicorp/aws"
      # Acepto cualquier versión 5.x pero no salto a la 6.
      version = "~> 5.0"
    }
  }
}

#provedor de nube
provider "aws" {
  region = var.region
}

#invoco al modulo, este es el puente. se le pasan los valores que el modulo necesita para trabajar
module "s3_website" {
  #indicarle a terraform donde esta el codigo
  source = "./modulos/s3_website"

  #paso variables de raiz al modulo, sin esto el modulo no tiene acceso
  region      = var.region
  bucket_name = var.bucket_name
  owner       = var.owner
}