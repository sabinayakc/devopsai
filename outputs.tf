###############################################################################
# VPC
###############################################################################

output "vpc_id" {
  description = "ID of the VPC."
  value       = module.vpc.vpc_id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets."
  value       = module.vpc.private_subnets
}

output "public_subnet_ids" {
  description = "IDs of the public subnets."
  value       = module.vpc.public_subnets
}

###############################################################################
# EKS
###############################################################################

output "cluster_name" {
  description = "EKS cluster name."
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "Endpoint for the EKS Kubernetes API."
  value       = module.eks.cluster_endpoint
}

output "cluster_oidc_issuer_url" {
  description = "OIDC issuer URL for the cluster (used for IRSA)."
  value       = module.eks.cluster_oidc_issuer_url
}

output "node_security_group_id" {
  description = "Security group ID attached to the EKS worker nodes."
  value       = module.eks.node_security_group_id
}

###############################################################################
# Aurora
###############################################################################

output "aurora_cluster_endpoint" {
  description = "Writer endpoint for the Aurora cluster."
  value       = module.aurora.cluster_endpoint
}

output "aurora_reader_endpoint" {
  description = "Reader endpoint for the Aurora cluster."
  value       = module.aurora.cluster_reader_endpoint
}

output "aurora_cluster_port" {
  description = "Port the Aurora cluster is listening on."
  value       = module.aurora.cluster_port
}
