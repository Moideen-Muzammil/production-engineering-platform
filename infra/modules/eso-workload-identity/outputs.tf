output "service_account_email" {
  description = "Google service account email used by External Secrets Operator"
  value       = google_service_account.eso.email
}
