variable "name" {
  type        = string
  description = "Prefijo para nombrar recursos"
}

variable "vpc_id" {
  type        = string
  description = "ID de la VPC"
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
