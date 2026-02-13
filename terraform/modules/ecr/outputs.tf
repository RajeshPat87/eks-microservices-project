output "repository_urls" {
  description = "Map of repository names to their URLs"
  value       = { for name, repo in aws_ecr_repository.microservices : name => repo.repository_url }
}

output "repository_arns" {
  description = "Map of repository names to their ARNs"
  value       = { for name, repo in aws_ecr_repository.microservices : name => repo.arn }
}

output "registry_id" {
  description = "The account ID of the registry"
  value       = values(aws_ecr_repository.microservices)[0].registry_id
}
