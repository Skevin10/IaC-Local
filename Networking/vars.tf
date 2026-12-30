variable "name" {
  type        = string
  description = "Prefijo para nombrar recursos"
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
