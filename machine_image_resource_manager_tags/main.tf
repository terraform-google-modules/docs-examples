data "google_project" "project" {
}

resource "google_tags_tag_key" "tag_key1" {
  parent     = "projects/${data.google_project.project.number}"
  short_name = "tagkey-${local.name_suffix}"
}

resource "google_tags_tag_value" "tag_value1" {
  parent     = google_tags_tag_key.tag_key1.id
  short_name = "tagvalue-${local.name_suffix}"
}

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
  params {
    resource_manager_tags = {
      (google_tags_tag_key.tag_key1.id) = (google_tags_tag_value.tag_value1.id)
    }
  }
}
