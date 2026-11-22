variable "location" {
  description = "Region where the Artifact Registry repository will be created"
  type        = string
}

variable "repository_id" {
  description = "Artifact Registry repository name"
  type        = string
  default     = "production-platform"
}

variable "description" {
  description = "Description of the Artifact Registry repository"
  type        = string
  default     = "Docker images for Production Engineering Platform"
}
