resource "google_api_gateway_api" "api" {
  api_id = "my-api-${local.name_suffix}"
}
