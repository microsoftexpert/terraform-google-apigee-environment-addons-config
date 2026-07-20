# variables.tf — terraform-google-apigee-environment-addons-config
#
# Standalone module: `google_apigee_environment_addons_config.this`. Environment-level add-on
# enablement (currently just Analytics).
#
# CONFIRMED via this Apigee family's established naming convention (every `_id`-suffixed
# cross-reference argument consumes `.id`, confirmed directly for `org_id`/`instance_id`/
# `envgroup_id` via live doc examples, and for `env_id` specifically via
# `google_apigee_target_server`'s own live doc example: `env_id = google_apigee_environment.foo.id`):
# `env_id` consumes the parent environment's own `.id` output directly. NOTE: this specific
# resource's own doc example is malformed upstream (an empty resource label with a `..id`
# reference) — the confirmed pattern is sourced from the sibling `target_server` resource's
# working example instead, not from this resource's own (broken) doc.
#
# NO `labels` VARIABLE, NO `self_link` ATTRIBUTE, NO `project` VARIABLE — confirmed absent.
#
# NO `deletion_policy` ARGUMENT — confirmed absent from this resource's own live schema (checked
# directly via `terraform providers schema -json`), unlike every other Apigee resource in this
# batch. This is a genuine divergence, not an oversight: destroying this resource always follows
# the provider's normal destroy behavior with no Terraform-side guard available.

variable "env_id" {
 description = <<-EOT
 The Apigee environment associated with this add-ons configuration
 (`google_apigee_environment_addons_config.this.env_id`). Required. Format
 `organizations/{{org_name}}/environments/{{env_name}}`.

 CONFIRMED via this family's established `_id`-suffix convention (verified directly for the
 sibling `google_apigee_target_server` resource, whose own live doc example is not broken) to
 consume the environment's `.id` output directly: `env_id = google_apigee_environment.this.id`
 — sourceable from `terraform-google-apigee-environment`'s own `id` output. This resource's own
 upstream doc example is malformed (an empty resource label with a literal `..id` reference)
 and was not used as the basis for this pattern.
 EOT
 type = string

 validation {
 condition = length(trimspace(var.env_id)) > 0
 error_message = "env_id: must be a non-empty string."
 }
}

variable "analytics_enabled" {
 description = <<-EOT
 Flag to enable/disable Analytics for this environment
 (`google_apigee_environment_addons_config.this.analytics_enabled`). Optional.
 EOT
 type = bool
 default = null
}

variable "timeouts" {
 description = <<-EOT
 Optional create/update/delete timeouts for
 `google_apigee_environment_addons_config.this`. CONFIRMED via the resource's own live doc:
 the provider's own defaults are notably short — 5 minutes for create/update, 0 minutes for
 delete (the shortest of any timeout block in this Apigee module family).
 EOT
 type = object({
 create = optional(string)
 update = optional(string)
 delete = optional(string)
 })
 default = null
}
