variable "region" {
  description = "region to deploy resources"
  type        = string
  default     = "us-east-2"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_01" {
  description = "public subnet 01"
  type        = string
  default     = "10.0.0.0/24"
}

variable "public_subnet_02" {
  description = "public subnet 02"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_01" {
  description = "private subnet 01"
  type        = string
  default     = "10.0.3.0/24"
}

variable "private_subnet_02" {
  description = "private subnet 02"
  type        = string
  default     = "10.0.4.0/24"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "staging"
}

variable "db_instance_type" {
  description = "type of instance for db"
  type        = string
  default     = "t2.medium"
}

variable "web_instance_type" {
  description = "type of instance for web"
  type        = string
  default     = "t2.small"
}