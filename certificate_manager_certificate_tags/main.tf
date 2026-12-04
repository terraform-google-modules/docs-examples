data "google_project" "project" {}

data "google_tags_tag_key" "tag_key" {
  parent     = data.google_project.project.id
  short_name = "tag-key-${local.name_suffix}"
}

data "google_tags_tag_value" "tag_value" {
  parent     = data.google_tags_tag_key.tag_key.id
  short_name = "tag-value-${local.name_suffix}"
}

resource "google_certificate_manager_certificate" "default" {
  name        = "tagged-cert-${local.name_suffix}"
  description = "Certificate with tags"
  scope       = "ALL_REGIONS"
  self_managed {
    pem_certificate = file("test-fixtures/cert.pem")
    pem_private_key = file("test-fixtures/private-key.pem")
  }
  tags = {
    (data.google_tags_tag_key.tag_key.namespaced_name) = data.google_tags_tag_value.tag_value.short_name
  }
}
