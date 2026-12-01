resource "google_compute_network" "custom" {
  name                    = "custom-vpc-${local.name_suffix}"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "default" {
  name          = "custom-subnet-${local.name_suffix}"
  ip_cidr_range = "10.0.0.0/24"
  region        = "us-central1"
  network       = google_compute_network.custom.id
}

resource "google_compute_instance_template" "default" {
  name         = "instance-template-${local.name_suffix}"
  machine_type = "e2-micro"

  disk {
    source_image = "debian-cloud/debian-13"
    auto_delete  = true
    boot         = true
  }

  network_interface {
    network    = google_compute_network.custom.id
    subnetwork = google_compute_subnetwork.default.id
  }

  metadata = {
    startup-script = <<-EOT
      #!/bin/bash
      echo "Hello World from MIG VM" > /var/www/html/index.html
      apt-get update -y
      apt-get install -y apache2
      systemctl start apache2
    EOT
  }
}

resource "google_compute_region_instance_group_manager" "foobar" {
  name               = "instance-group-manager-${local.name_suffix}"
  base_instance_name = "vm"
  region             = "us-central1"

  version {
    instance_template = google_compute_instance_template.default.id
  }

  target_size = 1
}

resource "google_compute_region_backend_service" "default" {
  name                  = "region-service-${local.name_suffix}"
  region                = "us-central1"
  description           = "Hello World 1234"
  port_name             = "http"
  protocol              = "HTTP"
  load_balancing_scheme = "EXTERNAL_MANAGED"

  backend {
    group                               = google_compute_region_instance_group_manager.foobar.instance_group
    balancing_mode                      = "IN_FLIGHT"
    capacity_scaler                     = 1.0
    max_in_flight_requests_per_instance = 100
    traffic_duration                    = "LONG"
  }

  health_checks = [google_compute_region_health_check.default.self_link]
}

resource "google_compute_region_health_check" "default" {
  name     = "rbs-health-check-${local.name_suffix}"
  region   = "us-central1"

  http_health_check {
    port = 80
  }
}
