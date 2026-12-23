# Unit tests run against mock providers, so they need no AWS credentials.

mock_provider "aws" {}
mock_provider "random" {}

variables {
  name                = "unit-test"
  cluster_name        = "unit-test"
  task_definition_arn = "arn:aws:ecs:eu-west-1:123456789012:task-definition/unit-test:1"
  subnets             = ["subnet-12345678"]
}

run "secure_defaults" {
  command = plan

  assert {
    condition     = !aws_ecs_service.this.network_configuration[0].assign_public_ip && !aws_ecs_service.this.enable_execute_command
    error_message = "Public IPs and ECS Exec must be off by default."
  }

  assert {
    condition     = aws_ecs_service.this.deployment_circuit_breaker[0].enable && aws_ecs_service.this.deployment_circuit_breaker[0].rollback
    error_message = "The deployment circuit breaker must be on with rollback by default."
  }

  assert {
    condition     = aws_ecs_service.this.launch_type == "FARGATE" && length(aws_ecs_service.this.load_balancer) == 0
    error_message = "The default must be Fargate with no load balancer."
  }
}

run "capacity_provider_and_load_balancer" {
  command = plan

  variables {
    capacity_provider_name   = "FARGATE_SPOT"
    capacity_provider_weight = 1
    target_group_arn         = "arn:aws:elasticloadbalancing:eu-west-1:123456789012:targetgroup/unit-test/0123456789abcdef"
    container_name           = "app"
    container_port           = 8080
  }

  assert {
    condition     = length(aws_ecs_service.this.capacity_provider_strategy) == 1 && length(aws_ecs_service.this.load_balancer) == 1
    error_message = "Capacity provider and load balancer blocks must be created when configured."
  }
}

run "rejects_invalid_launch_type" {
  command = plan

  variables {
    launch_type = "LAMBDA"
  }

  expect_failures = [var.launch_type]
}
