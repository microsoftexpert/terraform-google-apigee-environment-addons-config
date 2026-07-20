# SCOPE.md — terraform-google-apigee-environment-addons-config

## Design intent

Environment-level Apigee add-on enablement — currently just Analytics. Standalone module:
`google_apigee_environment_addons_config.this` is the sole resource.

## In scope

- `google_apigee_environment_addons_config.this` (keystone, standalone).

## Out of scope / consumed by id

- `terraform-google-apigee-environment` — required, referenced via `env_id` using the environment's
  own `.id` output directly. CONFIRMED via this family's established `_id`-suffix convention,
  verified concretely against the sibling `google_apigee_target_server` resource's own (working)
  live doc example — this resource's own upstream doc example is malformed (empty resource label,
  literal `..id` reference) and was not usable as the confirmation source.

## Consumes

| Input | Type | Source module |
|---|---|---|
| `env_id` | `string` | `terraform-google-apigee-environment` (required, `.id`) |

## 🔑 Required IAM Roles

- `roles/apigee.admin` — organization-wide Apigee administration, or a scoped
  `roles/apigee.environmentAdmin`.

## ☁️ GCP Prerequisites

- `apigee.googleapis.com` enabled.
- An Apigee environment must already exist (`terraform-google-apigee-environment`).
- Default timeouts: 5 minutes create/update, 0 minutes delete — the shortest timeout block of
  any resource in this Apigee module family.

## Emits

| Output | Description | Consumed by |
|---|---|---|
| `id` | Terraform-internal id, format `{{env_id}}` | None in this batch |

No `self_link`.

## Provider gotchas

- **No `deletion_policy` argument** — confirmed absent from this resource's own live schema
  (checked directly via `terraform providers schema -json`), unlike every other Apigee resource
  in this batch. This is the one resource in the whole first slice with no Terraform-side destroy
  guard available.
- **`env_id` consumes the environment's `.id` output** (the family's `_id`-suffix convention),
  confirmed indirectly via the sibling `target_server` resource since this resource's own doc
  example is broken upstream.
- **No `labels`, no `self_link`, no `project` argument** — confirmed absent.

## Design decisions

- No `deletion_policy` override possible — this resource has no such field to override.
