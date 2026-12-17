variable "region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

variable "project" {
  description = "Project name used for resource names and tags."
  type        = string
  default     = "chandu-tic-tac-toe"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets."
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets."
  type        = list(string)
  default     = ["10.20.101.0/24", "10.20.102.0/24"]
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing EC2 key pair name for SSH access."
  type        = string
  default     = "chandu-ttt-key"
}

variable "ssh_cidr_blocks" {
  description = "CIDR blocks allowed to SSH to the instance."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "http_cidr_blocks" {
  description = "CIDR blocks allowed to reach the app over HTTP."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "app_repo_url" {
  description = "Git repository containing the app and its Dockerfile."
  type        = string
  default     = "https://github.com/GandlaChandu/chandu-tic-tac-toe.git"
}

variable "app_port" {
  description = "Host port the app is published on."
  type        = number
  default     = 80
}
