########################################
# PROVIDER CONFIGURATION
########################################
provider "google" {
  project     = var.project_id
  region      = var.region
  zone        = var.zone
  credentials = file(var.gcp_credentials)
}

########################################
# VPC MODULE
########################################
module "vpc" {
  source      = "./Modules/vpc"
  vpc_name    = var.vpc_name
  subnet_name = var.subnet_name
  subnet_cidr = var.subnet_cidr
  region      = var.region
}

########################################
# MIG MODULE
########################################
module "mig" {
  source       = "./Modules/MIG"
  region       = var.region
  network      = module.vpc.network_name
  subnetwork   = module.vpc.subnet_name
  machine_type = "e2-micro"
  target_size  = 2
  vm_name      = var.vm_name
  vm_prefix    = var.vm_prefix
}

########################################
# HEALTH CHECK MODULE
########################################
module "http_hc" {
  source             = "./Modules/Healthcheck"
  name_prefix        = var.name_prefix
  port               = 80
  path               = "/"                 
  check_interval_sec = 15                  
  timeout_sec        = 5
  healthy_threshold  = 2
  unhealthy_threshold= 3
}

########################################
# LOAD BALANCER MODULE
########################################
module "lb" {
  source        = "./Modules/LB"
  name_prefix   = var.name_prefix
  backend_group = module.mig.instance_group        # MIG output
  health_check  = module.http_hc.health_check_id  # Health Check output
}
