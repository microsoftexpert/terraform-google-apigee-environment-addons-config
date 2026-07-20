# main.tf — terraform-google-apigee-environment-addons-config
#
# Standalone module: `google_apigee_environment_addons_config.this`. `env_id` consumes the
# parent environment's own `.id` output directly — confirmed via this family's established
# `_id`-suffix convention (verified for the sibling `target_server` resource's own working
# example, since this resource's own upstream doc example is malformed).

resource "google_apigee_environment_addons_config" "this" {
 env_id = var.env_id
 analytics_enabled = var.analytics_enabled

 dynamic "timeouts" {
 for_each = var.timeouts != null ? [var.timeouts]: []
 content {
 create = try(timeouts.value.create, null)
 update = try(timeouts.value.update, null)
 delete = try(timeouts.value.delete, null)
 }
 }
}
