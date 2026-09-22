locals {
  eks_module_source = "git::https://github.com/digvijaysingh54/eks-module.git"
  eks_module_ref     = "main" # switch to a tag (e.g. v0.1.0) once the tag-release workflow has produced one
}

module "vpc" {
  source = "${local.eks_module_source}//module/vpc?ref=${local.eks_module_ref}"

  cidr_vpc           = var.cidr_vpc
  vpc_name           = var.vpc_name
  subnet_count       = var.subnet_count
  cidr_subnet        = var.cidr_subnet
  availability_zones = var.availability_zones
  igw_name           = var.igw_name
  cidr_route         = var.cidr_route
  route_tb_name      = var.route_tb_name
}

module "sg" {
  source = "${local.eks_module_source}//module/sg?ref=${local.eks_module_ref}"

  sg_name             = var.sg_name
  sg_description      = var.sg_description
  vpc_id              = module.vpc.vpc_id_output
  ingress_cidr_blocks = var.ingress_cidr_blocks
  egress_cidr_blocks  = var.egress_cidr_blocks
}

module "eks" {
  source = "${local.eks_module_source}//module/eks?ref=${local.eks_module_ref}"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version
  subnets         = module.vpc.public_subnet_ids
  sg_id           = module.sg.sg_id_output
}

module "node-group" {
  source = "${local.eks_module_source}//module/node-group?ref=${local.eks_module_ref}"

  cluster_name_node = module.eks.cluster_name_output
  subnets_node      = module.vpc.public_subnet_ids
  sg_id_node        = module.sg.sg_id_output
  node_group_name   = var.node_group_name
  desire_capacity   = var.desire_capacity
  max_capacity      = var.max_capacity
  min_capacity      = var.min_capacity
}
