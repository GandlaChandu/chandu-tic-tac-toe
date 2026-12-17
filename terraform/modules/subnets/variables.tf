variable "name" {
  description = "Name prefix for the subnets and route tables."
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC to create the subnets in."
  type        = string
}

variable "internet_gateway_id" {
  description = "Internet gateway used as the default route for public subnets. Required when public_subnet_cidrs is not empty."
  type        = string
  default     = null
}

variable "availability_zones" {
  description = "Availability zones to spread subnets across (round-robin)."
  type        = list(string)

  validation {
    condition     = length(var.availability_zones) > 0
    error_message = "Provide at least one availability zone."
  }
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets."
  type        = list(string)
  default     = []
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets (no internet route)."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
