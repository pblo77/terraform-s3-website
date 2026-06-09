# terraform-s3-website

Este proyecto contiene la infraestructura como código (IaC) necesaria para realizar el **despliegue de un sitio web estático en un bucket de Amazon S3** utilizando **Terraform**. 

El proyecto está diseñado de forma modular para promover las buenas prácticas y la reutilización del código.

---

## 📁 Estructura del Proyecto

A partir de la raíz del repositorio, la estructura de archivos se organiza de la siguiente manera:

* **`modulos/s3_website/`**: Carpeta que contiene la lógica y los recursos encapsulados para la creación y configuración del sitio web en S3.
* **`.gitignore`**: Archivo de configuración para evitar rastrear archivos temporales de Terraform (como el estado local o variables sensibles).
* **`main.tf`**: Archivo principal donde se llama al módulo y se define el proveedor de infraestructura.
* **`variables.tf`**: Definición de las variables globales de entrada para parametrizar el despliegue.
* **`outputs.tf`**: Definición de los valores de salida (como la URL pública del sitio web generado).

---

## 🚀 Uso Básico

Para desplegar esta infraestructura, asegúrate de tener Terraform configurado y sigue estos pasos en tu terminal:

1. **Inicializar el directorio** (descarga los proveedores y módulos necesarios):
   ```bash
   terraform init
