# Module sources must be literal strings (Terraform does not allow variables/locals here).
# Bump the ?ref= tag on every source when a new eks-module release is cut.

module "vpc" {
  source = "git::https://github.com/digvijaysingh54/eks-module.git//module/vpc?ref=v0.0.4"

  cidr_vpc           = var.cidr_vpc
  vpc_name           = var.vpc_name
  subnet_count       = var.subnet_count
  cidr_subnet        = var.cidr_subnet
  availability_zones = var.availability_zones
  igw_name           = var.igw_name
  cidr_route         = var.cidr_route
  route_tb_name      = var.route_tb_name
  cluster_name       = var.cluster_name
}

module "sg" {
  source = "git::https://github.com/digvijaysingh54/eks-module.git//module/sg?ref=v0.0.4"

  sg_name             = var.sg_name
  sg_description      = var.sg_description
  vpc_id              = module.vpc.vpc_id_output
  ingress_cidr_blocks = var.ingress_cidr_blocks
  egress_cidr_blocks  = var.egress_cidr_blocks
  extra_ingress_rules = var.extra_ingress_rules
}

module "eks" {
  source = "git::https://github.com/digvijaysingh54/eks-module.git//module/eks?ref=v0.0.4"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version
  subnets         = module.vpc.public_subnet_ids
  sg_id           = module.sg.sg_id_output
  tags            = var.tags
}

module "node-group" {
  source = "git::https://github.com/digvijaysingh54/eks-module.git//module/node-group?ref=v0.0.4"

  cluster_name_node = module.eks.cluster_name_output
  subnets_node      = module.vpc.public_subnet_ids
  sg_id_node        = module.sg.sg_id_output
  node_group_name   = var.node_group_name
  desire_capacity   = var.desire_capacity
  max_capacity      = var.max_capacity
  min_capacity      = var.min_capacity
  instance_types    = var.node_instance_types
  ssh_key_name      = var.ssh_key_name
  tags              = var.tags
}