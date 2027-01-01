variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

## ---------------- VPC ----------------
variable "cidr_vpc" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
  default     = "eks-vpc"
}

variable "subnet_count" {
  description = "Number of public subnets to create"
  type        = number
  default     = 2
}

variable "cidr_subnet" {
  description = "Base CIDR prefix for subnets, e.g. 10.0"
  type        = string
  default     = "10.0"
}

variable "availability_zones" {
  description = "AZs to spread subnets across; empty uses all available AZs in the region"
  type        = list(string)
  default     = []
}

variable "igw_name" {
  description = "Internet gateway name"
  type        = string
  default     = "eks-igw"
}

variable "cidr_route" {
  description = "Destination CIDR for the public route"
  type        = string
  default     = "0.0.0.0/0"
}

variable "route_tb_name" {
  description = "Route table name"
  type        = string
  default     = "public-route-table"
}

## ------------- Security Group -------------
variable "sg_name" {
  description = "Name of the security group"
  type        = string
  default     = "eks-security-group"
}

variable "sg_description" {
  description = "Description of the security group"
  type        = string
  default     = "eks security group"
}

variable "ingress_cidr_blocks" {
  description = "CIDR blocks allowed to reach HTTP/HTTPS"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "egress_cidr_blocks" {
  description = "CIDR blocks allowed for egress rules"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

## ---------------- EKS ----------------
variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "my-cluster"
}

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster"
  type        = string
  default     = "1.35"
}

## ------------- Node Group -------------
variable "node_group_name" {
  description = "Name of the EKS managed node group"
  type        = string
  default     = "eks-node-group"
}

variable "desire_capacity" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "max_capacity" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 3
}

variable "min_capacity" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 1
}

variable "node_instance_types" {
  description = "EC2 instance types for worker nodes"
  type        = list(string)
  default     = ["t3.medium"]
}

variable "ssh_key_name" {
  description = "Existing EC2 key pair for node SSH access; null disables SSH"
  type        = string
  default     = null
}

variable "extra_ingress_rules" {
  description = "Extra security group ingress rules (e.g. SSH/NodePorts) - scope CIDRs tightly"
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  default = []
}

## ---------------- Common ----------------
variable "tags" {
  description = "Tags applied to EKS resources"
  type        = map(string)
  default = {
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}