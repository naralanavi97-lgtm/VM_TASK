variable "name_prefix" {
  description = "Prefix for the health check"
  type        = string
}

variable "port" {
  description = "Port number to check"
  type        = number
  default     = 80
}

variable "path" {
  description = "HTTP path to check for health"
  type        = string
  default     = "/"
}

variable "check_interval_sec" {
  description = "How often to perform health checks (seconds)"
  type        = number
  default     = 10
}

variable "timeout_sec" {
  description = "How long to wait for a response before marking it failed"
  type        = number
  default     = 5
}

variable "healthy_threshold" {
  description = "Number of consecutive successful checks to mark healthy"
  type        = number
  default     = 2
}

variable "unhealthy_threshold" {
  description = "Number of consecutive failed checks to mark unhealthy"
  type        = number
  default     = 3
}
