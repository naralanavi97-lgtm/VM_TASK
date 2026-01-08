variable "region" {
  description = "GCP region where the resources (VPC, subnets, or managed instance group) will be created"
  type        = string
}

variable "network" {
  description = "Name or self-link of the VPC network to which the resources will be attached"
  type        = string
}

variable "subnetwork" {
  description = "Name or self-link of the subnetwork within the VPC where the instances will be deployed"
  type        = string
}

variable "machine_type" {
  description = "Machine type to use for the compute instances (e.g., e2-micro, e2-medium)"
  type        = string
}

variable "target_size" {
  description = "Number of instances to run in the managed instance group"
  type        = number
}

variable "vm_name" {
  description = "Base name for the VM instances"
  type        = string
}

variable "vm_prefix" {
  description = "Prefix for naming MIG and template"
  type        = string
}

