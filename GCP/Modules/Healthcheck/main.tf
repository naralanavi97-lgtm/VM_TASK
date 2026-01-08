resource "google_compute_health_check" "http_hc" {
  name = "${var.name_prefix}-http-health-check"

  http_health_check {
    port         = var.port
    request_path = var.path
  }

  check_interval_sec  = var.check_interval_sec
  timeout_sec         = var.timeout_sec
  healthy_threshold   = var.healthy_threshold
  unhealthy_threshold = var.unhealthy_threshold
}
