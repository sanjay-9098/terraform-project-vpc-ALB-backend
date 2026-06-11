# Region
variable "aws_region" {
  description = "AWS region"
  type        = string
}

# VPC
variable "cidr" {
  description = "VPC CIDR block"
  type        = string
}

# Subnets
variable "subnet1_cidr" {
  description = "CIDR for subnet 1"
  type        = string
}

variable "subnet2_cidr" {
  description = "CIDR for subnet 2"
  type        = string
}

# Availability Zones
variable "az1" {
  description = "AZ for subnet 1"
  type        = string
}

variable "az2" {
  description = "AZ for subnet 2"
  type        = string
}

# EC2
variable "ami_id" {
  description = "ami id name"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

# S3
variable "s3_bucket_name" {
  description = "S3 bucket name"
  type        = string
}

