provider "aws" {
  region = "eu-west-1"
}

module "ecs_service" {
  source = "../../"

  name                = "example-minimal"
  cluster_name        = var.cluster_name
  task_definition_arn = var.task_definition_arn
  subnets             = var.subnets
  security_groups     = var.security_groups
}
