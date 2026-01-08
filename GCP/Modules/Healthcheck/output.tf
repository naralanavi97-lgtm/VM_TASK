output "health_check_id" {
  description = "ID of the created health check"
  value       = google_compute_health_check.http_hc.id
}
