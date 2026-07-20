# No `self_link` output and no labels-related output: confirmed absent from this resource.

output "id" {
 description = "Terraform-internal id, format {{env_id}}."
 value = google_apigee_environment_addons_config.this.id
}
