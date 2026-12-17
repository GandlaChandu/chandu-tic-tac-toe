variable "name" {
  description = "Name of the security group (used as a name prefix)."
  type        = string
}

variable "description" {
  description = "Description of the security group."
  type        = string
  default     = "Managed by Terraform"
}

variable "vpc_id" {
  description = "ID of the VPC for the security group."
  type        = string
}

variable "ingress_rules" {
  description = "Inbound rules. Use protocol \"-1\" for all traffic."
  type = list(object({
    description = string
    protocol    = string
    from_port   = number
    to_port     = number
    cidr_blocks = list(string)
  }))
  default = []
}

variable "allow_all_egress" {
  description = "Whether to allow all outbound IPv4 traffic."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
