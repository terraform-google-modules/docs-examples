data "google_compute_default_service_account" "default" {
}

resource "google_compute_instance" "vm" {
  name         = "my-vm-${local.name_suffix}"
  machine_type = "e2-micro"
  zone         = "us-central1-a"

  boot_disk {
    device_name = "my-disk-device-${local.name_suffix}"
    initialize_params {
      image = "debian-cloud/debian-13"
    }
  }

  network_interface {
    network = "default"
  }
}

resource "google_compute_machine_image" "image" {
  name            = "my-machine-image-${local.name_suffix}"
  source_instance = google_compute_instance.vm.self_link

  machine_image_encryption_key {
    kms_key_name = "projects/keys-project/locations/global/keyRings/key-ring/cryptoKeys/crypto-key-${local.name_suffix}"
  }
}

resource "google_compute_region_disk" "regiondisk" {
  name                                  = "my-region-disk-${local.name_suffix}"
  region                                = "us-central1"
  replica_zones                         = ["us-central1-a", "us-central1-f"]
  type                                  = "pd-ssd"
  source_machine_image                  = google_compute_machine_image.image.self_link
  source_machine_image_disk_device_name = google_compute_instance.vm.boot_disk[0].device_name

  source_machine_image_encryption_key {
    kms_key_name            = "projects/keys-project/locations/global/keyRings/key-ring/cryptoKeys/crypto-key-${local.name_suffix}"
    kms_key_service_account = data.google_compute_default_service_account.default.email
  }
}
