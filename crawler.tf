
resource "aws_glue_crawler" "prod_crawler" {
  classifiers = []
  configuration = jsonencode(
    {
      CreatePartitionIndex = true
      Version              = 1.0
    }
  )
  database_name          = "cb-bank-poc-catalog-db"
  description            = null
  name                   = "prod_crawler"
  region                 = "ap-southeast-1"
  role                   = "glue_service_role_for_poc"
  schedule               = null
  security_configuration = null
  table_prefix           = "prod_"
  tags                   = {}
  tags_all               = {}

  lake_formation_configuration {
    account_id                     = null
    use_lake_formation_credentials = false
  }

  lineage_configuration {
    crawler_lineage_settings = "DISABLE"
  }

  recrawl_policy {
    recrawl_behavior = "CRAWL_EVERYTHING"
  }

  s3_target {
    connection_name     = null
    dlq_event_queue_arn = null
    event_queue_arn     = null
    exclusions          = []
    path                = "s3://production-poc-datalake-cb-bank"
  }

  schema_change_policy {
    delete_behavior = "DEPRECATE_IN_DATABASE"
    update_behavior = "UPDATE_IN_DATABASE"
  }
}

resource "aws_glue_crawler" "raw_crawler" {
  classifiers = []
  configuration = jsonencode(
    {
      CreatePartitionIndex = true
      Version              = 1.0
    }
  )
  database_name          = "cb-bank-poc-catalog-db"
  description            = null
  name                   = "raw_crawler"
  region                 = "ap-southeast-1"
  role                   = "glue_service_role_for_poc"
  schedule               = null
  security_configuration = null
  table_prefix           = "raw_"
  tags                   = {}
  tags_all               = {}

  lake_formation_configuration {
    account_id                     = null
    use_lake_formation_credentials = false
  }

  lineage_configuration {
    crawler_lineage_settings = "DISABLE"
  }

  recrawl_policy {
    recrawl_behavior = "CRAWL_EVERYTHING"
  }

  s3_target {
    connection_name     = null
    dlq_event_queue_arn = null
    event_queue_arn     = null
    exclusions          = []
    path                = "s3://raw-poc-datalake-cb-bank"
  }

  schema_change_policy {
    delete_behavior = "DEPRECATE_IN_DATABASE"
    update_behavior = "UPDATE_IN_DATABASE"
  }
}