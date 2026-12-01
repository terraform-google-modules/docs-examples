resource "google_compute_target_instance" "custom_network" {
  name     = "custom-network-${local.name_suffix}"
  instance = google_compute_instance.target-vm.id
  network  = data.google_compute_network.target-vm.self_link
}

data "google_compute_network" "target-vm" {
  name = "default"
}

data "google_compute_image" "vmimage" {
  family  = "debian-12"
  project = "debian-cloud"
}

resource "google_compute_instance" "target-vm" {
  name         = "custom-network-target-vm-${local.name_suffix}"
  machine_type = "e2-medium"
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = data.google_compute_image.vmimage.self_link
    }
  }

  network_interface {
    network = "default"
  }
}
