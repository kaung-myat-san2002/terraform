resource "aws_glue_job" "this" {
  name     = var.name
  role_arn = var.role_arn
  connections = var.connections

  command {
    name            = var.command_name
    python_version  = var.python_version
    script_location = var.script_location
  }

  default_arguments = var.default_arguments

  execution_class = var.execution_class

  execution_property {
    max_concurrent_runs = var.max_concurrent_runs
  }

  glue_version        = var.glue_version
  #max_capacity        = var.max_capacity
  max_retries         = var.max_retries
  number_of_workers   = var.number_of_workers
  timeout             = var.timeout
  worker_type         = var.worker_type
}
