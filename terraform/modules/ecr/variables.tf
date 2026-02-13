variable "project_name" {
  description = "Project name prefix for ECR repositories"
  type        = string
}

variable "repository_names" {
  description = "List of repository names to create"
  type        = list(string)
  default     = ["calculator", "weather", "live-traffic", "frontend"]
}

variable "tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default     = {}
}
