# TFM Terraform Project

Este proyecto utiliza **Terraform** para gestionar y desplegar infraestructura en Azure DevOps.

## Estructura del Proyecto

- `main.tf`: Configuración principal de recursos.
- `variables.tf`: Definición de variables de entrada.
- `outputs.tf`: Salidas generadas tras el despliegue.
- `README.md`: Documentación del proyecto.

## Requisitos

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- Cuenta de Azure y permisos necesarios
- Azure CLI configurado

## Uso

1. Clona el repositorio:
   ```bash
   git clone https://github.com/SebastianVeloza/tfm_terraform.git
   cd tfm_terraform
   ```
2. Inicializa Terraform:
   ```bash
   terraform init
   ```
3. Previsualiza los cambios:
   ```bash
   terraform plan
   ```
4. Aplica la configuración:
   ```bash
   terraform apply
   ```

## Variables

Consulta el archivo `variables.tf` para ver y personalizar las variables necesarias.

## Limpieza

Para destruir los recursos creados:

```bash
terraform destroy
```

## Licencia

Este proyecto está bajo la licencia MIT.

---
