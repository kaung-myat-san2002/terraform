
# import {
#   to = aws_glue_job.raw_T24BRANCHES
#   id = "raw_T24BRANCHES "
# }

# resource "aws_glue_job" "prod_LoanAndDeposit" {
#   name = "prod_LoanAndDeposit"

#   role_arn = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"


#   command {
#     script_location = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/prod_LoanAndDeposit.py"
#     name            = "glueetl"
#     python_version  = "3"
#   }
#   execution_class = "STANDARD"
#   default_arguments = {
#     "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
#     "--enable-glue-datacatalog"      = "true"
#     "--enable-job-insights"          = "true"
#     "--enable-metrics"               = "true"
#     "--enable-observability-metrics" = "true"
#     "--enable-spark-ui"              = "true"
#     "--job-bookmark-option"          = "job-bookmark-enable"
#     "--job-language"                 = "python"
#     "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
#   }
# }

#  resource "aws_glue_job" "raw_LoadAndDeposit" {
#   name = "raw_LoadAndDeposit"

#   role_arn = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
#   connections               = [
#            "wac",
#         ]


#   command {
#     script_location = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/raw_LoadAndDeposit.py"
#     name            = "glueetl"
#     python_version  = "3"
#   }
#   execution_class = "STANDARD"
#   default_arguments = {
#     "--extra-py-files"               = "s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_common.py,s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_derived.py"
#     "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
#     "--enable-glue-datacatalog"      = "true"
#     "--enable-job-insights"          = "true"
#     "--enable-metrics"               = "true"
#     "--enable-observability-metrics" = "true"
#     "--enable-spark-ui"              = "true"
#     "--job-bookmark-option"          = "job-bookmark-enable"
#     "--job-language"                 = "python"
#     "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
#   }
# }

# resource "aws_glue_job" "prod_FBNK_ACCOUNT" {
#   name = "prod_FBNK_ACCOUNT"

#   role_arn    = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
#   connections = []


#   command {
#     script_location = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/prod_FBNK_ACCOUNT.py"
#     name            = "glueetl"
#     python_version  = "3"
#   }
#   execution_class = "FLEX"
#   default_arguments = {
#     "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
#     "--enable-glue-datacatalog"      = "true"
#     "--enable-job-insights"          = "true"
#     "--enable-metrics"               = "true"
#     "--enable-observability-metrics" = "true"
#     "--job-bookmark-option"          = "job-bookmark-enable"
#     "--job-language"                 = "python"
#     "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
#   }
# }

# resource "aws_glue_job" "raw_FDNK_ACCOUNT" {
#   name = "raw_FDNK_ACCOUNT"

#   role_arn    = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
#     connections               = [
#            "wac",
#         ]

#   command {
#     script_location = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/raw_FDNK_ACCOUNT.py"
#     name            = "glueetl"
#     python_version  = "3"
#   }
#   execution_class = "FLEX"
#   default_arguments = {
#     "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
#     "--enable-glue-datacatalog"      = "true"
#     "--enable-job-insights"          = "true"
#     "--enable-metrics"               = "true"
#     "--enable-observability-metrics" = "true"
#     "--job-bookmark-option"          = "job-bookmark-enable"
#     "--job-language"                 = "python"
#     "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
#   }
# }

# resource "aws_glue_job" "prod_account_closed" {
#   name = "prod_account_closed"

#   role_arn = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
#   connections = []

#   command {
#     script_location = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/prod_account_closed.py"
#     name            = "glueetl"
#     python_version  = "3"
#   }
#   execution_class = "FLEX"
#   default_arguments = {
#     "--extra-py-files"               = "s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_common.py,s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_derived.py"
#     "--enable-spark-ui"              = "true"
#     "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
#     "--enable-glue-datacatalog"      = "true"
#     "--enable-job-insights"          = "true"
#     "--enable-metrics"               = "true"
#     "--enable-observability-metrics" = "true"
#     "--job-bookmark-option"          = "job-bookmark-enable"
#     "--job-language"                 = "python"
#     "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
#   }
# }

# resource "aws_glue_job" "raw_account_closed" {
#   name = "raw_account_closed"

#   role_arn = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
#   connections = [
#     "wac",
#   ]

#   command {
#     script_location = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/raw_account_closed.py"
#     name            = "glueetl"
#     python_version  = "3"
#   }
#   execution_class = "FLEX"
#   default_arguments = {
#     "--enable-spark-ui"              = "true"
#     "--extra-py-files"               = "s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_common.py,s3://aws-glue-studio-transforms-737106620487-prod-ap-southeast-1/gs_derived.py"
#     "--TempDir"                      = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
#     "--enable-glue-datacatalog"      = "true"
#     "--enable-job-insights"          = "true"
#     "--enable-metrics"               = "true"
#     "--enable-observability-metrics" = "true"
#     "--job-bookmark-option"          = "job-bookmark-enable"
#     "--job-language"                 = "python"
#     "--spark-event-logs-path"        = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
#   }
# }

# resource "aws_glue_job" "raw_FDNK_CUSTOMER" {
#   name = "raw_FDNK_CUSTOMER"

#   role_arn = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
#   connections = [
#     "wac",
#   ]

#   command {
#     script_location = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/raw_FDNK_CUSTOMER.py"
#     name            = "glueetl"
#     python_version  = "3"
#   }
#   execution_class = "FLEX"
#   default_arguments = {
#     "--enable-spark-ui"                  = "true"
#     "--enable-continuous-cloudwatch-log" = "true"
#     "--TempDir"                          = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
#     "--enable-glue-datacatalog"          = "true"
#     "--enable-job-insights"              = "true"
#     "--enable-metrics"                   = "true"
#     "--enable-observability-metrics"     = "true"
#     "--job-bookmark-option"              = "job-bookmark-enable"
#     "--job-language"                     = "python"
#     "--spark-event-logs-path"            = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
#   }
# }

# resource "aws_glue_job" "prod_T24BRANCHES" {
#   name = "prod_T24BRANCHES "

#   role_arn = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
#   connections = []

#   command {
#     script_location = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/prod_T24BRANCHES .py"
#     name            = "glueetl"
#     python_version  = "3"
#   }
#   execution_class = "FLEX"
#   default_arguments = {
#     "--enable-spark-ui"                  = "true"
#     "--enable-continuous-cloudwatch-log" = "true"
#     "--TempDir"                          = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
#     "--enable-glue-datacatalog"          = "true"
#     "--enable-job-insights"              = "true"
#     "--enable-metrics"                   = "true"
#     "--enable-observability-metrics"     = "true"
#     "--job-bookmark-option"              = "job-bookmark-enable"
#     "--job-language"                     = "python"
#     "--spark-event-logs-path"            = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
#   }
# }

# resource "aws_glue_job" "raw_T24BRANCHES" {
#   name = "raw_T24BRANCHES "

#   role_arn = "arn:aws:iam::140023401698:role/glue_service_role_for_poc"
#   connections = [
#     "wac",
#   ]

#   command {
#     script_location = "s3://aws-glue-assets-140023401698-ap-southeast-1/scripts/raw_T24BRANCHES .py"
#     name            = "glueetl"
#     python_version  = "3"
#   }
#   execution_class = "FLEX"
#   default_arguments = {
#     "--enable-spark-ui"                  = "true"
#     "--enable-continuous-cloudwatch-log" = "true"
#     "--TempDir"                          = "s3://aws-glue-assets-140023401698-ap-southeast-1/temporary/"
#     "--enable-glue-datacatalog"          = "true"
#     "--enable-job-insights"              = "true"
#     "--enable-metrics"                   = "true"
#     "--enable-observability-metrics"     = "true"
#     "--job-bookmark-option"              = "job-bookmark-enable"
#     "--job-language"                     = "python"
#     "--spark-event-logs-path"            = "s3://aws-glue-assets-140023401698-ap-southeast-1/sparkHistoryLogs/"
#   }
# }