variable "name" {
  description = "Name tag for the instance."
  type        = string
}

variable "ami_id" {
  description = "AMI ID. When null, the latest AMI from ami_ssm_parameter is used."
  type        = string
  default     = null
}

variable "ami_ssm_parameter" {
  description = "SSM parameter holding the AMI ID used when ami_id is null (default: Ubuntu 24.04 LTS amd64)."
  type        = string
  default     = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "Subnet to launch the instance in."
  type        = string
}

variable "security_group_ids" {
  description = "Security groups attached to the instance."
  type        = list(string)
}

variable "key_name" {
  description = "Existing EC2 key pair name for SSH, or null for none."
  type        = string
  default     = null
}

variable "associate_public_ip_address" {
  description = "Whether to assign a public IPv4 address."
  type        = bool
  default     = true
}

variable "user_data" {
  description = "User data script run on first boot."
  type        = string
  default     = null
}

variable "user_data_replace_on_change" {
  description = "Whether changing user_data recreates the instance."
  type        = bool
  default     = true
}

variable "root_volume_size" {
  description = "Root EBS volume size in GiB."
  type        = number
  default     = 10
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
