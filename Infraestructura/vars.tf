variable "region" {
  type        = string
  description = "Región de AWS"
}

variable "project" {
  type        = string
  description = "Nombre del proyecto"
}

variable "environment" {
  type        = string
  description = "Ambiente (dev o prod)"
}

variable "vpc_cidr" {
  type        = string
  description = "Rango CIDR de la VPC"
}

variable "azs" {
  type        = list(string)
  description = "Dos zonas de disponibilidad"
}

variable "public_subnets" {
  type        = list(string)
  description = "CIDR de las subredes públicas"
}

variable "private_subnets" {
  type        = list(string)
  description = "CIDR de las subredes privadas"
}

variable "single_nat_gateway" {
  type        = bool
  description = "true usa un solo NAT Gateway; false usa uno por zona"
}

variable "allowed_cidr" {
  type        = string
  description = "CIDR que puede entrar al ALB"
}

variable "alb_port" {
  type        = number
  description = "Puerto público del ALB"
}

variable "app_port" {
  type        = number
  description = "Puerto de la API"
}

variable "ami_ssm_parameter" {
  type        = string
  description = "Parámetro SSM con el ID de la AMI"
}

variable "instance_type" {
  type        = string
  description = "Tipo de instancia"
}

variable "cpu_credits" {
  type        = string
  description = "Créditos de CPU para instancias T"
}

variable "volume_size" {
  type        = number
  description = "Tamaño del disco raíz en GB"
}

variable "min_size" {
  type        = number
  description = "Mínimo de instancias"

  validation {
    condition     = var.min_size >= 2
    error_message = "El mínimo debe ser al menos 2 instancias."
  }
}

variable "max_size" {
  type        = number
  description = "Máximo de instancias"
}

variable "desired_capacity" {
  type        = number
  description = "Instancias deseadas"
}

variable "health_check_path" {
  type        = string
  description = "Ruta del health check"
}
