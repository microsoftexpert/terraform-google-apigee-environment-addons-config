terraform {
 required_version = ">= 1.12.0"

 required_providers {
 google = {
 source = "hashicorp/google"
 version = "~> 7.0"
 }
 }
}

module "apigee_org" {
 source = "git::https://github.com/microsoftexpert/terraform-google-apigee-organization.git?ref=v1.0.0"

 project_id = "casey-example-apigee"
 analytics_region = "us-central1"
 disable_vpc_peering = true
}

module "apigee_environment" {
 source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment.git?ref=v1.0.0"

 org_id = module.apigee_org.id
 name = "prod"
}

module "apigee_environment_addons_config" {
 source = "git::https://github.com/microsoftexpert/terraform-google-apigee-environment-addons-config.git?ref=v1.0.0"

 env_id = module.apigee_environment.id
 analytics_enabled = true
}
