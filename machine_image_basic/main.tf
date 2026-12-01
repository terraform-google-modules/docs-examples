resource "google_compute_instance" "vm" {
  name         = "my-vm-${local.name_suffix}"
  machine_type = "e2-medium"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-13"
    }
  }

  network_interface {
    network = "default"
  }
}

resource "google_compute_machine_image" "image" {
  name            = "my-image-${local.name_suffix}"
  source_instance = google_compute_instance.vm.self_link
}
