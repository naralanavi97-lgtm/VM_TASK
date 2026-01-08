resource "google_compute_instance_template" "web_tpl" {
  name_prefix  = "${var.vm_prefix}-tpl-"
  machine_type = var.machine_type

  disk {
    boot         = true
    auto_delete = true
    source_image = "debian-cloud/debian-11"
  }

  network_interface {
    network    = var.network
    subnetwork = var.subnetwork
    access_config {}
  }

  metadata_startup_script = <<-EOF
    #!/bin/bash
    apt update -y
    apt install -y nginx
    systemctl start nginx
  EOF

  tags = ["web"]
}

resource "google_compute_region_instance_group_manager" "web_mig" {
  name               = "${var.vm_prefix}-mig" 
  region             = var.region
  base_instance_name = var.vm_name

  version {
    instance_template = google_compute_instance_template.web_tpl.id
  }

  target_size = var.target_size
}
