resource "google_vertex_ai_featurestore" "featurestore" {
  name   = "terraform_entitytype_3-${local.name_suffix}"
  labels = {
    foo = "bar"
  }
  region = "us-central1"
  online_serving_config {
    fixed_node_count = 2
  }
}

resource "google_vertex_ai_featurestore_entitytype" "entity" {
  name                     = "terraform_entitytype_3-${local.name_suffix}"
  labels = {
    foo = "bar"
  }
  description              = "test description"
  featurestore             = google_vertex_ai_featurestore.featurestore.id
  offline_storage_ttl_days = 30
}
