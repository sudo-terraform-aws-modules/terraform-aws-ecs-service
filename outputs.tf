output "id" {
  description = "ECS Service ID"
  value       = aws_ecs_service.this.id
}

output "name" {
  description = "ECS Service name"
  value       = aws_ecs_service.this.name
}

output "cluster" {
  description = "ECS Cluster the service belongs to"
  value       = aws_ecs_service.this.cluster
}
