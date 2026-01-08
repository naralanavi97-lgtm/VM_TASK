variable "name_prefix" {
  description = "Prefix for all LB resources (e.g., naven)"
  type        = string
}

variable "backend_group" {
  description = "Instance group to attach to the backend service"
  type        = string
}

variable "health_check" {
  description = "Health check ID to use for backend service"
  type        = string
}
