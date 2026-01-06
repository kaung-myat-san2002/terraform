variable "name" {}
variable "role_arn" {}
variable "command_name" {}
variable "python_version" {}
variable "script_location" {}
variable "default_arguments" {
  type = map(string)
}
variable "execution_class" {}
variable "max_concurrent_runs" {
  type = number
}
variable "glue_version" {}
#variable "max_capacity" {}
variable "max_retries" {}
variable "number_of_workers" {}
variable "timeout" {}
variable "worker_type" {}
variable "connections" {
  type = list(string)
  default = [  ]
}

