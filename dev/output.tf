output "vpc_id" {
  value = module.vpc.vpc_id_output
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "eks_cluster_name" {
  value = module.eks.cluster_name_output
}

output "eks_cluster_endpoint" {
  value = module.eks.cluster_endpoint_output
}

output "node_group_role_arn" {
  value = module.node-group.role_arn
}