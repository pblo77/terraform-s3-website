#capturo el output del modulo y lo muestro en la terminal para no tener que ir hasta la consola de aws por la url.
output "website_url" {
  description = "URL publica del sitio web desplegado"
  value       = module.s3_website.website_url
}