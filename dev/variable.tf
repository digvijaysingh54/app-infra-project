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
  description = "List of availability zones (unused internally, kept for compatibility)"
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
  description = "CIDR blocks allowed for ingress rules"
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
