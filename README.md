<!-- prettier-ignore-start -->
# terraform-aws-ecs-service

| [![Terraform CI](https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-service/actions/workflows/main.yml/badge.svg)](https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-service/actions/workflows/main.yml) | [![Terraform](https://img.shields.io/badge/terraform-%3E%3D1.3.0-7B42BC?logo=terraform)](versions.tf) | [![AWS provider](https://img.shields.io/badge/aws%20provider-%3E%3D6.0.0-FF9900)](versions.tf) | [![License](https://img.shields.io/github/license/sudo-terraform-aws-modules/terraform-aws-ecs-service)](LICENSE) |
| --- | --- | --- | --- |

<img width="600" alt="SUDO x AWS" src="https://github.com/user-attachments/assets/f7044ff9-afce-4811-91c6-2f3c95635abb" />

This module creates a secure and configurable ECS service supporting Fargate and EC2 launch types, optional load balancer integration, capacity provider strategies, and deployment circuit breakers.

## Usage

### Basic Fargate Service

```hcl
module "ecs_service" {
  source  = "sudo-terraform-aws-modules/ecs-service/aws"
  version = "2.0.0"

  name                = "my-service"
  cluster_name        = module.ecs_cluster.name
  task_definition_arn = module.ecs_task.task_definition_arn
  subnets             = module.vpc.private_subnets
  security_groups     = [aws_security_group.service.id]
}
```

### Fargate Service with Load Balancer

```hcl
module "ecs_service" {
  source  = "sudo-terraform-aws-modules/ecs-service/aws"
  version = "2.0.0"

  name                = "my-service"
  cluster_name        = module.ecs_cluster.name
  task_definition_arn = module.ecs_task.task_definition_arn
  desired_count       = 2
  subnets             = module.vpc.private_subnets
  security_groups     = [aws_security_group.service.id]

  target_group_arn                  = aws_lb_target_group.this.arn
  container_name                    = "app"
  container_port                    = 8080
  health_check_grace_period_seconds = 60

  tags = {
    Environment = "prod"
  }
}
```

### Service with Capacity Provider (instead of launch type)

```hcl
module "ecs_service" {
  source  = "sudo-terraform-aws-modules/ecs-service/aws"
  version = "2.0.0"

  name                     = "my-service"
  cluster_name             = module.ecs_cluster.name
  task_definition_arn      = module.ecs_task.task_definition_arn
  subnets                  = module.vpc.private_subnets
  capacity_provider_name   = "FARGATE_SPOT"
  capacity_provider_weight = 1
}
```

### Service with ECS Exec enabled

```hcl
module "ecs_service" {
  source  = "sudo-terraform-aws-modules/ecs-service/aws"
  version = "2.0.0"

  name                   = "my-service"
  cluster_name           = module.ecs_cluster.name
  task_definition_arn    = module.ecs_task.task_definition_arn
  subnets                = module.vpc.private_subnets
  enable_execute_command = true  # requires task_role_arn with SSM permissions
}
```

See [examples/minimal](examples/minimal) and [examples/complete](examples/complete).

## Things to know before you apply

**Deployment circuit breaker is on by default.** Failed deployments stop and roll back. Set `enable_deployment_circuit_breaker = false` to keep the 1.x behaviour.

**Capacity providers replace the launch type.** Set both `capacity_provider_name` and `capacity_provider_weight`, otherwise `launch_type` is still sent.

<!-- prettier-ignore-end -->

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.3.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.0.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.1.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 6.0.0 |
| <a name="provider_random"></a> [random](#provider\_random) | >= 3.1.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_ecs_service.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ecs_service) | resource |
| [random_string.this](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/string) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_assign_public_ip"></a> [assign\_public\_ip](#input\_assign\_public\_ip) | (optional) Assign a public IP to the task ENI. Default: false | `bool` | `false` | no |
| <a name="input_capacity_provider_name"></a> [capacity\_provider\_name](#input\_capacity\_provider\_name) | (optional) Capacity provider name. When set, a capacity\_provider\_strategy block is created and launch\_type is ignored. | `string` | `null` | no |
| <a name="input_capacity_provider_weight"></a> [capacity\_provider\_weight](#input\_capacity\_provider\_weight) | (optional) Capacity provider weight. Required when capacity\_provider\_name is set. | `number` | `null` | no |
| <a name="input_cluster_name"></a> [cluster\_name](#input\_cluster\_name) | Specify the cluster name | `string` | n/a | yes |
| <a name="input_container_name"></a> [container\_name](#input\_container\_name) | (optional) Container name to associate with the load balancer. Required when target\_group\_arn is set. | `string` | `null` | no |
| <a name="input_container_port"></a> [container\_port](#input\_container\_port) | (optional) Container port to associate with the load balancer. Required when target\_group\_arn is set. | `number` | `null` | no |
| <a name="input_desired_count"></a> [desired\_count](#input\_desired\_count) | (optional) Desired number of tasks. Default: 1 | `number` | `1` | no |
| <a name="input_enable_deployment_circuit_breaker"></a> [enable\_deployment\_circuit\_breaker](#input\_enable\_deployment\_circuit\_breaker) | (optional) Enable deployment circuit breaker to stop a failed deployment. Default: true | `bool` | `true` | no |
| <a name="input_enable_deployment_rollback"></a> [enable\_deployment\_rollback](#input\_enable\_deployment\_rollback) | (optional) Automatically roll back when deployment circuit breaker triggers. Default: true | `bool` | `true` | no |
| <a name="input_enable_execute_command"></a> [enable\_execute\_command](#input\_enable\_execute\_command) | (optional) Enable ECS Exec on the service. Requires a task role with SSM permissions. Default: false | `bool` | `false` | no |
| <a name="input_health_check_grace_period_seconds"></a> [health\_check\_grace\_period\_seconds](#input\_health\_check\_grace\_period\_seconds) | (optional) Seconds to wait after a task starts before health checks count against it. Only applies when target\_group\_arn is set. Default: 30 | `number` | `30` | no |
| <a name="input_launch_type"></a> [launch\_type](#input\_launch\_type) | (optional) Launch type. Valid values: EC2, FARGATE, EXTERNAL. Default: FARGATE | `string` | `"FARGATE"` | no |
| <a name="input_name"></a> [name](#input\_name) | (optional) Specify the name for the service. Default: randomly generated | `string` | `null` | no |
| <a name="input_propagate_tags"></a> [propagate\_tags](#input\_propagate\_tags) | (optional) Propagate tags from SERVICE or TASK\_DEFINITION to tasks. Default: SERVICE | `string` | `"SERVICE"` | no |
| <a name="input_scheduling_strategy"></a> [scheduling\_strategy](#input\_scheduling\_strategy) | (optional) Scheduling strategy. Valid values: REPLICA, DAEMON. Default: REPLICA | `string` | `"REPLICA"` | no |
| <a name="input_security_groups"></a> [security\_groups](#input\_security\_groups) | (optional) Security group IDs for the service. | `list(string)` | `[]` | no |
| <a name="input_subnets"></a> [subnets](#input\_subnets) | (optional) Subnet IDs for the service. Required for FARGATE launch type. | `list(string)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | (optional) Tags to apply to the ECS service. | `map(string)` | `{}` | no |
| <a name="input_target_group_arn"></a> [target\_group\_arn](#input\_target\_group\_arn) | (optional) ARN of the load balancer target group. When set, a load\_balancer block is created. | `string` | `null` | no |
| <a name="input_task_definition_arn"></a> [task\_definition\_arn](#input\_task\_definition\_arn) | Specify the Task Definition ARN | `string` | n/a | yes |
| <a name="input_wait_for_steady_state"></a> [wait\_for\_steady\_state](#input\_wait\_for\_steady\_state) | (optional) Wait for the service to reach a steady state before completing apply. Default: false | `bool` | `false` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_cluster"></a> [cluster](#output\_cluster) | ECS Cluster the service belongs to |
| <a name="output_id"></a> [id](#output\_id) | ECS Service ID |
| <a name="output_name"></a> [name](#output\_name) | ECS Service name |
<!-- END_TF_DOCS -->
