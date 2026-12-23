# Changelog

All notable changes to this module are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the module uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [2.0.0] - 2026-12-23

### Added

- Deployment circuit breaker with rollback, on by default
- `scheduling_strategy`, `propagate_tags`, `wait_for_steady_state`, `health_check_grace_period_seconds` and `tags` variables
- `id`, `name` and `cluster` outputs
- Examples, unit tests and CI from the SUDO module template

### Changed

- **Breaking:** requires Terraform >= 1.3.0 and AWS provider >= 6.0.0
- Service tags propagate to tasks by default
- Resources are renamed to `this`, with `moved` blocks to preserve state

### Fixed

- Load balancer and capacity provider blocks are created only when configured

[Unreleased]: https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-service/compare/v2.0.0...HEAD
[2.0.0]: https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-service/releases/tag/v2.0.0
