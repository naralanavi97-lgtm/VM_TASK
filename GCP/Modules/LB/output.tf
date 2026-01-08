output "backend_service_id" {
  description = "ID of the backend service"
  value       = google_compute_backend_service.backend.id
}

output "url_map_id" {
  description = "ID of the URL map"
  value       = google_compute_url_map.url_map.id
}

output "http_proxy_id" {
  description = "ID of the HTTP proxy"
  value       = google_compute_target_http_proxy.http_proxy.id
}

output "forwarding_rule_id" {
  description = "ID of the global forwarding rule"
  value       = google_compute_global_forwarding_rule.http_rule.id
}
