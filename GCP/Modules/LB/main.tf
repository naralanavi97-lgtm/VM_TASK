# Backend Service
resource "google_compute_backend_service" "backend" {
  name                  = "${var.name_prefix}-web-backend"
  protocol              = "HTTP"
  port_name             = "http"
  load_balancing_scheme = "EXTERNAL"
  health_checks         = [var.health_check]

  backend {
    group = var.backend_group
  }
}

# URL Map
resource "google_compute_url_map" "url_map" {
  name            = "${var.name_prefix}-web-url-map"
  default_service = google_compute_backend_service.backend.id
}

# Target HTTP Proxy
resource "google_compute_target_http_proxy" "http_proxy" {
  name    = "${var.name_prefix}-web-http-proxy"
  url_map = google_compute_url_map.url_map.id
}

# Global Forwarding Rule
resource "google_compute_global_forwarding_rule" "http_rule" {
  name       = "${var.name_prefix}-http-forwarding-rule"
  port_range = "80"
  target     = google_compute_target_http_proxy.http_proxy.id
}
