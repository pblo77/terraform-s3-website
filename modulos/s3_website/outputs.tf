# construyo la URL del sitio
output "website_url" {
  description = "URL publica del sitio web estatico en s3"
  value       = "http://${var.bucket_name}.s3-website-${var.region}.amazonaws.com"
}