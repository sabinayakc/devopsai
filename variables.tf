###############################################################################
# General
###############################################################################

variable "aws_region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "us-east-2"
}

variable "environment" {
  description = "Deployment environment name (e.g. Development, Staging, Production)."
  type        = string
  default     = "Development"
}

variable "project_name" {
  description = "Project name used for resource naming and tagging."
  type        = string
  default     = "demo"
}

variable "name_prefix" {
  description = "Prefix applied to resource names."
  type        = string
  default     = "demo-dev"
}

###############################################################################
# Networking
###############################################################################

variable "vpc_cidr" {
  description = "CIDR block for the VPC. /16 recommended to leave room for EKS pod IPs."
  type        = string
  default     = "10.0.0.0/16"
}

variable "az_count" {
  description = "Number of Availability Zones to spread subnets across."
  type        = number
  default     = 3
}

variable "single_nat_gateway" {
  description = "Use a single NAT gateway (cost saving, suitable for Development). Set false for HA."
  type        = bool
  default     = true
}

###############################################################################
# EKS
###############################################################################

variable "cluster_name" {
  description = "Name of the EKS cluster."
  type        = string
  default     = "demo-dev-eks"
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS cluster."
  type        = string
  default     = "1.31"
}

variable "node_instance_type" {
  description = "EC2 instance type for the managed node group."
  type        = string
  default     = "t3.medium"
}

variable "node_desired_size" {
  description = "Desired number of worker nodes."
  type        = number
  default     = 1
}

variable "node_min_size" {
  description = "Minimum number of worker nodes."
  type        = number
  default     = 1
}

variable "node_max_size" {
  description = "Maximum number of worker nodes."
  type        = number
  default     = 10
}

###############################################################################
# Aurora Serverless v2 (PostgreSQL)
###############################################################################

variable "db_name" {
  description = "Initial database name created in the Aurora cluster."
  type        = string
  default     = "appdb"
}

variable "db_master_username" {
  description = "Master username for the Aurora cluster."
  type        = string
  default     = "dbadmin"
}

variable "db_master_password" {
  description = "Master password for the Aurora cluster. Provided via a sensitive variable, never committed."
  type        = string
  sensitive   = true
}

variable "aurora_engine_version" {
  description = "Aurora PostgreSQL engine version."
  type        = string
  default     = "16.4"
}

variable "aurora_min_capacity" {
  description = "Minimum Aurora Serverless v2 capacity in ACUs."
  type        = number
  default     = 0.5
}

variable "aurora_max_capacity" {
  description = "Maximum Aurora Serverless v2 capacity in ACUs."
  type        = number
  default     = 2
}
