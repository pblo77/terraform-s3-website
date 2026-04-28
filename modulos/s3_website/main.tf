#creando el bucket s3 que va a alojar mi sitio web antihacks jaja
resource "aws_s3_bucket" "website" {
  bucket = var.bucket_name

  #Etiquetas
  tags = {
    Environment = "dev"
    Owner       = var.owner
    Project     = "Betek"
  }
}

# le digo a s3 que este bucket va a funcionar como hosting website
# index.html es el archivo que se carga cuando alguien visita la URL.
resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.website.id
  index_document {
    suffix = "index.html"
  }
}

#poner el acceso publico para que se pueda ver desde el navegador
resource "aws_s3_bucket_public_access_block" "website" {
  bucket = aws_s3_bucket.website.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

#defino un politica que permita a cualquier usuario de internet leer los archivos del bucket para que no de error
resource "aws_s3_bucket_policy" "website" {
  bucket = aws_s3_bucket.website.id

  #depends on para que la politica se aplique despues de que el bloqueo publico este desactivado
  depends_on = [aws_s3_bucket_public_access_block.website]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.website.arn}/*"
      }
    ]
  })
}


#subo el archivo HTML al bucket como un objeto s3, el content type le dice al navegador que es una pagina web y no un archivo de descarga
resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.website.id
  key          = "index.html"
  content_type = "text/html"

  #el contenido HTML lo escribo aqui porque si. ok no, es para no usar un archivo externo y que todo quede en terraform.
  content = <<-HTML
    <!DOCTYPE html>
    <html lang="es">
      <head>
        <meta charset="UTF-8" />
        <title>Examen Terraform</title>
      </head>
      <body>
        <h1>Bienvenido al examen Terraform</h1>
        <p><strong>Estudiante:</strong> Juan Pablo Zuluaga Agustín</p>
        <p><strong>Fecha:</strong> 27 de abril de 2026</p>
      </body>
    </html>
  HTML

  tags = {
    Environment = "dev"
    Owner       = var.owner
    Project     = "Betek"
  }
}