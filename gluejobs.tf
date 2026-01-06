module "prod_FBNK_CUSTOMER" {
  source = "./modules/glue_job"

  name            = "prod_FBNK_CUSTOMER"
  role_arn        = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
  command_name    = "glueetl"
  python_version  = "3"
  script_location = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/prod_FBNK_CUSTOMER.py"

  default_arguments = {
    "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
    "--enable-glue-datacatalog"      = "true"
    "--enable-job-insights"          = "true"
    "--enable-metrics"               = "true"
    "--enable-observability-metrics" = "true"
    "--job-bookmark-option"          = "job-bookmark-enable"
    "--job-language"                 = "python"
    "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
  }

  execution_class     = "FLEX"
  max_concurrent_runs = 1
  glue_version        = "5.0"
  #max_capacity         = 2
  max_retries       = 0
  number_of_workers = 2
  timeout           = 120
  worker_type       = "G.1X"
}



module "prod_LoanAndDeposit" {
  source              = "./modules/glue_job"
  python_version      = "3"
  command_name        = "glueetl"
  max_concurrent_runs = "1"
  script_location     = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/prod_LoanAndDeposit.py"
  default_arguments = {
    "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
    "--enable-glue-datacatalog"      = "true"
    "--enable-job-insights"          = "true"
    "--enable-metrics"               = "true"
    "--enable-observability-metrics" = "true"
    "--enable-spark-ui"              = "true"
    "--job-bookmark-option"          = "job-bookmark-enable"
    "--job-language"                 = "python"
    "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
  }
  execution_class = "STANDARD"
  glue_version    = "5.0"
  #max_capacity              = 2
  max_retries       = 0
  name              = "prod_LoanAndDeposit"
  number_of_workers = 2
  role_arn          = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"

  timeout     = 120
  worker_type = "G.1X"

}

module "raw_LoadAndDeposit" {
  source      = "./modules/glue_job"
  connections = ["wac"]
  default_arguments = {
    "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
    "--enable-glue-datacatalog"      = "true"
    "--enable-job-insights"          = "true"
    "--enable-metrics"               = "true"
    "--enable-observability-metrics" = "true"
    "--enable-spark-ui"              = "true"
    "--extra-py-files"               = "s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_common.py,s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_derived.py"
    "--job-bookmark-option"          = "job-bookmark-enable"
    "--job-language"                 = "python"
    "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
  }
  execution_class     = "STANDARD"
  glue_version        = "5.0"
  max_retries         = 0
  name                = "raw_LoadAndDeposit"
  number_of_workers   = 2
  role_arn            = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
  timeout             = 120
  worker_type         = "G.1X"
  python_version      = "3"
  command_name        = "glueetl"
  max_concurrent_runs = "1"
  script_location     = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/raw_LoadAndDeposit.py"

}

module "prod_FBNK_ACCOUNT" {
  source      = "./modules/glue_job"
  connections = []
  default_arguments = {
    "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
    "--enable-glue-datacatalog"      = "true"
    "--enable-job-insights"          = "true"
    "--enable-metrics"               = "true"
    "--enable-observability-metrics" = "true"
    "--job-bookmark-option"          = "job-bookmark-enable"
    "--job-language"                 = "python"
    "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
  }
  execution_class   = "FLEX"
  glue_version      = "5.0"
  max_retries       = 0
  name              = "prod_FBNK_ACCOUNT"
  number_of_workers = 2
  role_arn          = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"

  timeout             = 120
  worker_type         = "G.1X"
  python_version      = "3"
  command_name        = "glueetl"
  max_concurrent_runs = "1"
  script_location     = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/prod_FBNK_ACCOUNT.py"
}

module "raw_FDNK_ACCOUNT" {
  source = "./modules/glue_job"
  connections = [
    "wac",
  ]
  default_arguments = {
    "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
    "--enable-glue-datacatalog"      = "true"
    "--enable-job-insights"          = "true"
    "--enable-metrics"               = "true"
    "--enable-observability-metrics" = "true"
    "--job-bookmark-option"          = "job-bookmark-enable"
    "--job-language"                 = "python"
    "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
  }
  execution_class     = "FLEX"
  glue_version        = "5.0"
  max_retries         = 0
  name                = "raw_FDNK_ACCOUNT"
  number_of_workers   = 2
  role_arn            = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
  timeout             = 120
  worker_type         = "G.1X"
  python_version      = "3"
  command_name        = "glueetl"
  max_concurrent_runs = "1"
  script_location     = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/raw_FDNK_ACCOUNT.py"
}

module "prod_account_closed" {
  source      = "./modules/glue_job"
  connections = []
  default_arguments = {
    "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
    "--enable-glue-datacatalog"      = "true"
    "--enable-job-insights"          = "true"
    "--enable-metrics"               = "true"
    "--enable-observability-metrics" = "true"
    "--enable-spark-ui"              = "true"
    "--extra-py-files"               = "s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_common.py,s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_derived.py"
    "--job-bookmark-option"          = "job-bookmark-enable"
    "--job-language"                 = "python"
    "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
  }
  execution_class     = "FLEX"
  glue_version        = "5.0"
  max_retries         = 0
  name                = "prod_account_closed"
  number_of_workers   = 2
  role_arn            = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
  timeout             = 120
  worker_type         = "G.1X"
  python_version      = "3"
  command_name        = "glueetl"
  max_concurrent_runs = "1"
  script_location     = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/prod_account_closed.py"
}

module "raw_account_closed" {
  source = "./modules/glue_job"
  connections = [
    "wac",
  ]
  default_arguments = {
    "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
    "--enable-glue-datacatalog"      = "true"
    "--enable-job-insights"          = "true"
    "--enable-metrics"               = "true"
    "--enable-observability-metrics" = "true"
    "--enable-spark-ui"              = "true"
    "--extra-py-files"               = "s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_common.py,s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_derived.py"
    "--job-bookmark-option"          = "job-bookmark-enable"
    "--job-language"                 = "python"
    "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
  }
  execution_class     = "FLEX"
  glue_version        = "5.0"
  max_retries         = 0
  name                = "raw_account_closed"
  number_of_workers   = 2
  role_arn            = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
  timeout             = 120
  worker_type         = "G.1X"
  python_version      = "3"
  command_name        = "glueetl"
  max_concurrent_runs = "1"
  script_location     = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/raw_account_closed.py"
}

module "raw_FDNK_CUSTOMER" {
  source = "./modules/glue_job"
  connections = [
    "wac",
  ]
  default_arguments = {
    "--TempDir"                          = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
    "--enable-continuous-cloudwatch-log" = "true"
    "--enable-glue-datacatalog"          = "true"
    "--enable-job-insights"              = "true"
    "--enable-metrics"                   = "true"
    "--enable-observability-metrics"     = "true"
    "--enable-spark-ui"                  = "true"
    "--job-bookmark-option"              = "job-bookmark-enable"
    "--job-language"                     = "python"
    "--spark-event-logs-path"            = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
  }
  execution_class     = "FLEX"
  glue_version        = "5.0"
  max_retries         = 0
  name                = "raw_FDNK_CUSTOMER"
  number_of_workers   = 2
  role_arn            = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
  timeout             = 120
  worker_type         = "G.1X"
  python_version      = "3"
  command_name        = "glueetl"
  max_concurrent_runs = "1"
  script_location     = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/raw_FDNK_CUSTOMER.py"
}

module "prod_T24BRANCHES" {
  source      = "./modules/glue_job"
  connections = []
  default_arguments = {
    "--TempDir"                          = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
    "--enable-continuous-cloudwatch-log" = "true"
    "--enable-glue-datacatalog"          = "true"
    "--enable-job-insights"              = "true"
    "--enable-metrics"                   = "true"
    "--enable-observability-metrics"     = "true"
    "--enable-spark-ui"                  = "true"
    "--job-bookmark-option"              = "job-bookmark-enable"
    "--job-language"                     = "python"
    "--spark-event-logs-path"            = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
  }
  execution_class     = "FLEX"
  glue_version        = "5.0"
  max_retries         = 0
  name                = "prod_T24BRANCHES "
  number_of_workers   = 2
  role_arn            = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
  timeout             = 120
  worker_type         = "G.1X"
  python_version      = "3"
  command_name        = "glueetl"
  max_concurrent_runs = "1"
  script_location     = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/prod_T24BRANCHES .py"
}

module "raw_T24BRANCHES" {
  source = "./modules/glue_job"
  connections = [
    "wac",
  ]
  default_arguments = {
    "--TempDir"                          = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
    "--enable-continuous-cloudwatch-log" = "true"
    "--enable-glue-datacatalog"          = "true"
    "--enable-job-insights"              = "true"
    "--enable-metrics"                   = "true"
    "--enable-observability-metrics"     = "true"
    "--enable-spark-ui"                  = "true"
    "--job-bookmark-option"              = "job-bookmark-enable"
    "--job-language"                     = "python"
    "--spark-event-logs-path"            = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
  }
  execution_class     = "FLEX"
  glue_version        = "5.0"
  max_retries         = 0
  name                = "raw_T24BRANCHES "
  number_of_workers   = 2
  role_arn            = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
  timeout             = 480
  worker_type         = "G.1X"
  python_version      = "3"
  command_name        = "glueetl"
  max_concurrent_runs = "1"
  script_location     = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/raw_T24BRANCHES .py"
}