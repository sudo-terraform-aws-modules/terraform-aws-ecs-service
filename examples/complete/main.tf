provider "aws" {
  region = "eu-west-1"
}

module "ecs_service" {
  source = "../../"

  name                   = "example-complete"
  cluster_name           = var.cluster_name
  task_definition_arn    = var.task_definition_arn
  desired_count          = 2
  subnets                = var.subnets
  security_groups        = var.security_groups
  enable_execute_command = true
  wait_for_steady_state  = true

  capacity_provider_name   = "FARGATE_SPOT"
  capacity_provider_weight = 1

  target_group_arn                  = var.target_group_arn
  container_name                    = "app"
  container_port                    = 8080
  health_check_grace_period_seconds = 60

  tags = {
    Environment = "STG"
  }
}
