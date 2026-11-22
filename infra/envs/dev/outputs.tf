output "workload_identity_pool_name" {
  value = module.workload_identity.workload_identity_pool_name
}

output "workload_identity_provider_name" {
  value = module.workload_identity.workload_identity_provider_name
}

output "github_actions_service_account" {
  value = module.workload_identity.service_account_email
}
