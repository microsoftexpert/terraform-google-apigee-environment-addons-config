# ☁️ Google Cloud **Apigee Environment Add-ons Configuration** Terraform Module

> Manages environment-level Apigee add-on enablement (currently just Analytics). Targets
> `hashicorp/google ~> 7.0`.

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.12.0-7B42BC?logo=terraform)
![Provider](https://img.shields.io/badge/google-~%3E7.0-4285F4?logo=googlecloud)
![Module Version](https://img.shields.io/badge/module-v1.0.0-1F6FEB)
![Module Type](https://img.shields.io/badge/type-standalone-8957E5)
![Resource Count](https://img.shields.io/badge/resources-1-2E7D32)
![Posture](https://img.shields.io/badge/posture-plan--only-174EA6)

---

## 🧩 Overview

- Provisions a single `google_apigee_environment_addons_config` — currently the only supported
 environment-level add-on is Analytics enablement.
- Confirmed to have **no `deletion_policy` argument** — the one resource in this Apigee batch
 with no Terraform-side destroy guard available.

> 💡 **Why it matters:** unlike org-level add-ons (`terraform-google-apigee-addons-config`), this
> resource governs enablement scoped to a single environment — useful when different
> environments (prod vs. dev) need different feature sets.

---

## ❤️ Support this project

If these Terraform modules have been helpful to you or your organization, I'd appreciate your support in any of the following ways:

- ⭐ **Star this repository** to help others discover this Terraform module.
- 🤝 **Connect with me on LinkedIn:** [linkedin.com/in/microsoftexpert](https://www.linkedin.com/in/microsoftexpert)
- ☕ **Buy me a coffee:** [buymeacoffee.com/microsoftexpert](https://buymeacoffee.com/microsoftexpert)

Whether it's a star, a professional connection, or a coffee, every gesture helps keep these modules actively maintained and continually improving. Thank you for being part of the community!

---

## 🗺️ Where this fits

```mermaid
flowchart LR
 ENV["terraform-google-apigee-environment<br/>(same batch, required)"]:::keystone
 THIS["terraform-google-apigee-environment-addons-config<br/>(this module — standalone)"]:::thismodule

 ENV -.->|"id -> env_id"| THIS

 classDef thismodule fill:#4285F4,color:#FFFFFF,stroke:#174EA6,stroke-width:1px;
 classDef keystone fill:#174EA6,color:#FFFFFF,stroke:#174EA6,stroke-width:1px;
```

---

## 🧬 What this builds

```mermaid
flowchart TB
 subgraph Inputs
 ENVID["var.env_id"]
 AE["var.analytics_enabled"]
 end

 KEYSTONE["google_apigee_environment_addons_config.this"]:::keystone

 OUTID["id"]

 ENVID --> KEYSTONE
 AE --> KEYSTONE

 KEYSTONE --> OUTID

 classDef keystone fill:#174EA6,color:#FFFFFF,stroke:#174EA6,stroke-width:1px;
```

**Resource inventory**: one resource, `google_apigee_environment_addons_config.this`.

---

## ✅ Provider / Versions

| Item | Value |
|---|---|
| Terraform | `>= 1.12.0` |
| `google` provider | `~> 7.0` |
| Provider block | None — the caller configures `google` |

**Schema notes that bite**:

- `env_id` consumes the parent environment's `.id` output (this family's `_id`-suffix
 convention) — confirmed indirectly via the sibling `google_apigee_target_server` resource's
 own live doc example, since this resource's own upstream doc example is malformed (an empty
 resource label with a literal `..id` reference).
- **No `deletion_policy` argument** — confirmed absent from this resource's own live schema,
 unlike every other Apigee resource in this batch.
- Default timeouts are notably short: 5 minutes for create/update, 0 minutes for delete — the
 shortest of any timeout block in this Apigee module family.
- No `labels`, no `self_link`, no `project` argument — confirmed absent.

---

## 🔑 Required IAM Roles

- `roles/apigee.admin` — organization-wide Apigee administration, or a scoped
 `roles/apigee.environmentAdmin`.

---

## ☁️ GCP Prerequisites

- `apigee.googleapis.com` enabled (via `terraform-google-project-services`).
- An Apigee environment must already exist (`terraform-google-apigee-environment`).
- Default timeouts: 5 minutes create/update, 0 minutes delete.

---

## 📁 Module Structure

```
terraform-google-apigee-environment-addons-config/
├── providers.tf # required_providers + required_version
├── variables.tf # env_id, analytics_enabled, timeouts
├── main.tf # google_apigee_environment_addons_config.this
├── outputs.tf # id
├── README.md
├── SCOPE.md
└── examples/
 └── basic/
```

---

## ⚙️ Quick Start

```hcl
module "apigee_environment_addons_config" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

  env_id            = module.apigee_environment.id
  analytics_enabled = true
}
```

> ℹ️ The caller configures the `google` provider block with valid ADC, Workload Identity
> Federation, or a service-account key per our authentication model.

---

## 🔌 Cross-Module Contract

**Consumes**

| Input | Type | Source module |
|---|---|---|
| `env_id` | `string` | `terraform-google-apigee-environment` (required — consumes its `.id` output) |

**Emits**

| Output | Description | Consumed by |
|---|---|---|
| `id` | Terraform-internal id, format `{{env_id}}` | None in this batch |

No `self_link`.

---

## 📚 Example Library

<details>
<summary><strong>1 · Enable Analytics</strong></summary>

```hcl
module "apigee_environment_addons_config" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

  env_id            = module.apigee_environment.id
  analytics_enabled = true
}
```
</details>

<details>
<summary><strong>2 · Disable Analytics explicitly</strong></summary>

```hcl
module "apigee_environment_addons_config" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

  env_id            = module.apigee_environment.id
  analytics_enabled = false
}
```
</details>

<details>
<summary><strong>3 · Leave analytics_enabled at the provider default</strong></summary>

```hcl
module "apigee_environment_addons_config" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

  env_id = module.apigee_environment.id
}
```
</details>

<details>
<summary><strong>4 · Custom create/update timeouts</strong></summary>

```hcl
module "apigee_environment_addons_config" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

  env_id            = module.apigee_environment.id
  analytics_enabled = true

  timeouts = {
    create = "10m"
    update = "10m"
  }
}
```
</details>

<details>
<summary><strong>5 · Applied to a staging environment</strong></summary>

```hcl
module "apigee_environment_addons_config_staging" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

  env_id            = module.apigee_environment_staging.id
  analytics_enabled = false
}
```

> 💡 Disabling Analytics in non-production environments is a common cost-control choice.
</details>

<details>
<summary><strong>6 · Applied per-environment via for_each in the caller's own composition</strong></summary>

```hcl
locals {
  environment_analytics = {
    prod    = true
    staging = false
    dev     = false
  }
}

module "apigee_environment_addons_config" {
  source   = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"
  for_each = local.environment_analytics

  env_id            = module.apigee_environment[each.key].id
  analytics_enabled = each.value
}
```

> 💡 This module itself has no natural child collection — the caller composes multiple
> instances of it via `for_each` when multiple environments need distinct add-on states.
</details>

<details>
<summary><strong>7 · Reading the configuration id downstream</strong></summary>

```hcl
module "apigee_environment_addons_config" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

  env_id            = module.apigee_environment.id
  analytics_enabled = true
}

output "environment_addons_config_id" {
  value = module.apigee_environment_addons_config.id
}
```
</details>

<details>
<summary><strong>8 · Paired with org-level add-ons for a complete feature rollout</strong></summary>

```hcl
module "apigee_addons_config" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-addons-config.git?ref=v1.0.0"

  org = module.apigee_org.name

  addons_config = {
    api_security_config = { enabled = true }
  }
}

module "apigee_environment_addons_config" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

  env_id            = module.apigee_environment.id
  analytics_enabled = true

  depends_on = [module.apigee_addons_config]
}
```
</details>

<details>
<summary><strong>9 · Multi-region environments with uniform analytics</strong></summary>

```hcl
module "apigee_environment_addons_config_us" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

  env_id            = module.apigee_environment_us.id
  analytics_enabled = true
}

module "apigee_environment_addons_config_eu" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

  env_id            = module.apigee_environment_eu.id
  analytics_enabled = true
}
```
</details>

<details>
<summary><strong>10 · 🏗️ End-to-end composition</strong></summary>

```hcl
module "apigee_org" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-organization.git?ref=v1.0.0"

  project_id          = "casey-prod-apigee"
  analytics_region    = "us-central1"
  disable_vpc_peering = true
}

module "apigee_environment" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment.git?ref=v1.0.0"

  org_id = module.apigee_org.id
  name   = "prod"
}

module "apigee_environment_addons_config" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

  env_id            = module.apigee_environment.id
  analytics_enabled = true
}
```

> 💡 The environment must exist before its add-ons configuration can be applied.
</details>

---

## 📥 Inputs

| Group | Variables |
|---|---|
| Identity | `env_id` |
| Add-ons | `analytics_enabled` |
| Lifecycle | `timeouts` (no `deletion_policy` — confirmed absent from this resource) |

<details>
<summary>Full <code>object</code> schemas</summary>

```hcl
variable "env_id" {
  type = string
}

variable "analytics_enabled" {
  type    = bool
  default = null
}

variable "timeouts" {
  type = object({
    create = optional(string)
    update = optional(string)
    delete = optional(string)
  })
  default = null
}
```
</details>

---

## 🧾 Outputs

| Output | Description |
|---|---|
| `id` | Terraform-internal id, format `{{env_id}}` |

No `self_link` output — confirmed absent from this resource.

---

## 🧠 Architecture Notes

- `env_id` consumes the environment's `.id` output, consistent with this family's `_id`-suffix
 convention — confirmed indirectly via the sibling `target_server` resource since this
 resource's own doc example is broken upstream.
- **No `deletion_policy`** — this is the one resource in the whole first Apigee slice with no
 Terraform-side guard against accidental destruction.
- Timeouts are notably short (5m create/update, 0m delete) reflecting that this resource is a
 lightweight configuration flag, not a provisioning operation.

---

## 🧱 Design Principles

| Concern | Secure default | Opt-out (explicit) |
|---|---|---|
| Analytics visibility | No default asserted — caller sets `analytics_enabled` explicitly | N/A — this resource has no secure-by-default posture beyond leaving the provider default in place |

---

## 🚀 Runbook

```bash
terraform init -backend=false
terraform validate
terraform fmt -check
```

Pin `?ref=v1.0.0` — never a branch. This library is plan-only; a human applies from CI with valid
credentials.

---

## 🧪 Testing

`validate`/`fmt -check` confirm structural and syntactic correctness only. They cannot catch
GCP-side rejections — e.g. applying this resource against an environment that does not exist
surfaces only at `apply` time against a real project.

---

## 💬 Example Output

```
id = "organizations/casey-prod-apigee/environments/prod"
```

---

## 🔍 Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `destroy` succeeds unexpectedly with no prompt | No `deletion_policy` guard exists on this resource — confirmed absent from schema | There is no Terraform-side protection here; rely on state locking/review process instead |
| `apply` is unexpectedly slow to time out | Default `delete` timeout is 0 minutes | Set an explicit `timeouts.delete` if longer waits are ever needed |

---

## 🔗 Related Docs

- [`google_apigee_environment_addons_config` resource docs](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/apigee_environment_addons_config)
- `terraform-google-apigee-environment` — required parent module
- `terraform-google-apigee-addons-config` — the org-level counterpart to this module
- This module's [`SCOPE.md`](./SCOPE.md)
