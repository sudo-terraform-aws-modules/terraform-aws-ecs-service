variable "cluster_name" {
  description = "Name of an existing ECS cluster"
  type        = string
}

variable "task_definition_arn" {
  description = "ARN of the task definition to run"
  type        = string
}

variable "subnets" {
  description = "Private subnet IDs for the tasks"
  type        = list(string)
}

variable "security_groups" {
  description = "Security group IDs for the tasks"
  type        = list(string)
}

variable "target_group_arn" {
  description = "ARN of the load balancer target group"
  type        = string
}
