resource "aws_glue_catalog_table" "prod_account_closed" {
  catalog_id    = "140023401698"
  database_name = "cb-bank-poc-catalog-db"
  description   = null
  name          = "prod_account_closed"
  owner         = "owner"
  parameters = {
    "CRAWL_RUN_ID"                     = "45fad211-ad82-4c36-8402-220b04320f0a"
    "CrawlerSchemaDeserializerVersion" = "1.0"
    "CrawlerSchemaSerializerVersion"   = "1.0"
    "UPDATED_BY_CRAWLER"               = "prod_crawler"
    "averageRecordSize"                = "76"
    "classification"                   = "parquet"
    "compressionType"                  = "none"
    "objectCount"                      = "13680"
    "partition_filtering.enabled"      = "true"
    "recordCount"                      = "78058"
    "sizeKey"                          = "15426801"
    "typeOfData"                       = "file"
  }
  region             = "ap-southeast-1"
  retention          = 0
  table_type         = "EXTERNAL_TABLE"
  view_expanded_text = null
  view_original_text = null

  partition_index {
    index_name = "crawler_partition_index"
    keys = [
      "year",
      "month",
      "day",
    ]
  }

  partition_keys {
    comment = null
    name    = "year"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "month"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "day"
    type    = "string"
  }

  storage_descriptor {
    additional_locations = []
    bucket_columns       = []
    compressed           = false
    input_format         = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat"
    location             = "s3://production-poc-datalake-cb-bank/account_closed/"
    number_of_buckets    = -1
    output_format        = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat"
    parameters = {
      "CRAWL_RUN_ID"                     = "45fad211-ad82-4c36-8402-220b04320f0a"
      "CrawlerSchemaDeserializerVersion" = "1.0"
      "CrawlerSchemaSerializerVersion"   = "1.0"
      "UPDATED_BY_CRAWLER"               = "prod_crawler"
      "averageRecordSize"                = "76"
      "classification"                   = "parquet"
      "compressionType"                  = "none"
      "objectCount"                      = "13680"
      "partition_filtering.enabled"      = "true"
      "recordCount"                      = "78058"
      "sizeKey"                          = "15426801"
      "typeOfData"                       = "file"
    }
    stored_as_sub_directories = false

    columns {
      comment    = null
      name       = "closingdate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "customerid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "accountnumber"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "ccy"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "closingbalance"
      parameters = {}
      type       = "decimal(18,2)"
    }
    columns {
      comment    = null
      name       = "branchcode"
      parameters = {}
      type       = "string"
    }

    ser_de_info {
      name = null
      parameters = {
        "serialization.format" = "1"
      }
      serialization_library = "org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe"
    }
  }
}


resource "aws_glue_catalog_table" "prod_fbnk_account" {
  catalog_id    = "140023401698"
  database_name = "cb-bank-poc-catalog-db"
  description   = null
  name          = "prod_fbnk_account"
  owner         = "owner"
  parameters = {
    "CRAWL_RUN_ID"                     = "bef2760d-4eaf-4932-8636-fbcf287278ce"
    "CrawlerSchemaDeserializerVersion" = "1.0"
    "CrawlerSchemaSerializerVersion"   = "1.0"
    "UPDATED_BY_CRAWLER"               = "prod_crawler"
    "averageRecordSize"                = "111"
    "classification"                   = "parquet"
    "compressionType"                  = "none"
    "objectCount"                      = "22"
    "partition_filtering.enabled"      = "true"
    "recordCount"                      = "3900623"
    "sizeKey"                          = "263032953"
    "typeOfData"                       = "file"
  }
  region             = "ap-southeast-1"
  retention          = 0
  table_type         = "EXTERNAL_TABLE"
  view_expanded_text = null
  view_original_text = null

  partition_index {
    index_name = "crawler_partition_index"
    keys = [
      "year",
      "month",
      "day",
    ]
  }

  partition_keys {
    comment = null
    name    = "year"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "month"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "day"
    type    = "string"
  }

  storage_descriptor {
    additional_locations = []
    bucket_columns       = []
    compressed           = false
    input_format         = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat"
    location             = "s3://production-poc-datalake-cb-bank/fbnk_account/"
    number_of_buckets    = -1
    output_format        = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat"
    parameters = {
      "CRAWL_RUN_ID"                     = "bef2760d-4eaf-4932-8636-fbcf287278ce"
      "CrawlerSchemaDeserializerVersion" = "1.0"
      "CrawlerSchemaSerializerVersion"   = "1.0"
      "UPDATED_BY_CRAWLER"               = "prod_crawler"
      "averageRecordSize"                = "111"
      "classification"                   = "parquet"
      "compressionType"                  = "none"
      "objectCount"                      = "22"
      "partition_filtering.enabled"      = "true"
      "recordCount"                      = "3900623"
      "sizeKey"                          = "263032953"
      "typeOfData"                       = "file"
    }
    stored_as_sub_directories = false

    columns {
      comment    = null
      name       = "recid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cobdate"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "customer"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "accountholdername1"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "accountholdername2"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "accountholdershortname"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "mnemonic"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "postingrestrict"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "linksbacct"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "remark"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "accountstatus"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "acopndate"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "compliancecode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "pilot"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "subcategory"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "compliancegroup"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "inactivemarker"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "openingactualbalance"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "openclearedbalance"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "onlineactualbalance"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "onlineclearedbalance"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "workingbalance"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "interest"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "passbook"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "openingdate"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "valuedate"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "alternateaccounttype"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "alternateaccountnumber"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "jointholder"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "relationcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "jointcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "availablebalance"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "isclosedonline"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "closurereason"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "closurenote"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "recordstatus"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "currno"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "t24datetime"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "authoriser"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "deptcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "altaccttype1"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "altaccttype2"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "altaccttype3"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "altaccttype4"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "altaccttype5"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "altaccttype6"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "co_code"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "currency"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "limit_ref"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "category"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cobdate_parsed"
      parameters = {}
      type       = "date"
    }

    ser_de_info {
      name = null
      parameters = {
        "serialization.format" = "1"
      }
      serialization_library = "org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe"
    }
  }
}


resource "aws_glue_catalog_table" "prod_fbnk_customer" {
  catalog_id    = "140023401698"
  database_name = "cb-bank-poc-catalog-db"
  description   = null
  name          = "prod_fbnk_customer"
  owner         = "owner"
  parameters = {
    "CRAWL_RUN_ID"                     = "bef2760d-4eaf-4932-8636-fbcf287278ce"
    "CrawlerSchemaDeserializerVersion" = "1.0"
    "CrawlerSchemaSerializerVersion"   = "1.0"
    "UPDATED_BY_CRAWLER"               = "prod_crawler"
    "averageRecordSize"                = "114"
    "classification"                   = "parquet"
    "compressionType"                  = "none"
    "objectCount"                      = "20"
    "partition_filtering.enabled"      = "true"
    "recordCount"                      = "2957759"
    "sizeKey"                          = "154719379"
    "typeOfData"                       = "file"
  }
  region             = "ap-southeast-1"
  retention          = 0
  table_type         = "EXTERNAL_TABLE"
  view_expanded_text = null
  view_original_text = null

  partition_index {
    index_name = "crawler_partition_index"
    keys = [
      "year",
      "month",
      "day",
    ]
  }

  partition_keys {
    comment = null
    name    = "year"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "month"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "day"
    type    = "string"
  }

  storage_descriptor {
    additional_locations = []
    bucket_columns       = []
    compressed           = false
    input_format         = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat"
    location             = "s3://production-poc-datalake-cb-bank/fbnk_customer/"
    number_of_buckets    = -1
    output_format        = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat"
    parameters = {
      "CRAWL_RUN_ID"                     = "bef2760d-4eaf-4932-8636-fbcf287278ce"
      "CrawlerSchemaDeserializerVersion" = "1.0"
      "CrawlerSchemaSerializerVersion"   = "1.0"
      "UPDATED_BY_CRAWLER"               = "prod_crawler"
      "averageRecordSize"                = "114"
      "classification"                   = "parquet"
      "compressionType"                  = "none"
      "objectCount"                      = "20"
      "partition_filtering.enabled"      = "true"
      "recordCount"                      = "2957759"
      "sizeKey"                          = "154719379"
      "typeOfData"                       = "file"
    }
    stored_as_sub_directories = false

    columns {
      comment    = null
      name       = "recid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cobdate"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "fathername"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "mnemonic"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "relationcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "relationcustomer"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "reverserelationcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "reldelvoption"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "role"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "moreroleinfo"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "rolenote"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "fcycustomer"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "recordstatus"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "currno"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "inputter"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "t24datetime"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "authoriser"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "auditdatetime"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "shortname"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "sector"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "industry"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "target"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "nationality"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "name1"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "residence"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "contactdate"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "legalid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "legaldocumentname"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "legalholdername"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "legalissuedauthority"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "legalissueddate"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "legalexpirydate"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "name2"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "office"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "companybook"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "street"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "address"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "givenname"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "familyname"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "gender"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "dateofbirth"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "maritalstatus"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "phone"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "mobile"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "email"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "towncountry"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "occupation"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "postalcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "country"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "status"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "otherofficer1"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "otherofficer2"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cobdate_parsed"
      parameters = {}
      type       = "date"
    }

    ser_de_info {
      name = null
      parameters = {
        "serialization.format" = "1"
      }
      serialization_library = "org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe"
    }
  }
}

resource "aws_glue_catalog_table" "prod_loananddeposit" {
  catalog_id    = "140023401698"
  database_name = "cb-bank-poc-catalog-db"
  description   = null
  name          = "prod_loananddeposit"
  owner         = "owner"
  parameters = {
    "CRAWL_RUN_ID"                     = "2ac9a287-fd50-4fc6-82a1-83d1a614c97f"
    "CrawlerSchemaDeserializerVersion" = "1.0"
    "CrawlerSchemaSerializerVersion"   = "1.0"
    "UPDATED_BY_CRAWLER"               = "prod_crawler"
    "averageRecordSize"                = "292"
    "classification"                   = "parquet"
    "compressionType"                  = "none"
    "objectCount"                      = "329"
    "partition_filtering.enabled"      = "true"
    "recordCount"                      = "1422565"
    "sizeKey"                          = "172709297"
    "typeOfData"                       = "file"
  }
  region             = "ap-southeast-1"
  retention          = 0
  table_type         = "EXTERNAL_TABLE"
  view_expanded_text = null
  view_original_text = null

  partition_index {
    index_name = "crawler_partition_index"
    keys = [
      "year",
      "month",
      "day",
    ]
  }

  partition_keys {
    comment = null
    name    = "year"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "month"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "day"
    type    = "string"
  }

  storage_descriptor {
    additional_locations = []
    bucket_columns       = []
    compressed           = false
    input_format         = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat"
    location             = "s3://production-poc-datalake-cb-bank/LoanAndDeposit/"
    number_of_buckets    = -1
    output_format        = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat"
    parameters = {
      "CRAWL_RUN_ID"                     = "2ac9a287-fd50-4fc6-82a1-83d1a614c97f"
      "CrawlerSchemaDeserializerVersion" = "1.0"
      "CrawlerSchemaSerializerVersion"   = "1.0"
      "UPDATED_BY_CRAWLER"               = "prod_crawler"
      "averageRecordSize"                = "292"
      "classification"                   = "parquet"
      "compressionType"                  = "none"
      "objectCount"                      = "329"
      "partition_filtering.enabled"      = "true"
      "recordCount"                      = "1422565"
      "sizeKey"                          = "172709297"
      "typeOfData"                       = "file"
    }
    stored_as_sub_directories = false

    columns {
      comment    = null
      name       = "cobdate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "category"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "categorydes"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cbloandesc"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cbsubproduct"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "crossrefno"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "industry"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "sectorid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "customerid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "customername"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "nrcnumber"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "interestrate"
      parameters = {}
      type       = "decimal(18,2)"
    }
    columns {
      comment    = null
      name       = "penaltyrate"
      parameters = {}
      type       = "decimal(18,2)"
    }
    columns {
      comment    = null
      name       = "branchcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "pilot"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "accountnumber"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "accountcontract"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "ccy"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "approvedamount"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "cbsubperiod"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "valuedate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "maturitydate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "contractstatus"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "outstandingamount"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "nextrepaymentdate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "nextmonthprincipal"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "nextmonthinterest"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "nextmonthcommamt"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "nextmonthchgamt"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "totalinterestprincipal"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "totprincipaloutstanding"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pdprincipal"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pdstatus"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "pdinterest"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pdcommission"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pdcharges"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "latefees"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pastdueamt"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pddays"
      parameters = {}
      type       = "int"
    }
    columns {
      comment    = null
      name       = "pdfrequency"
      parameters = {}
      type       = "int"
    }
    columns {
      comment    = null
      name       = "address"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "mobilenumber"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "emailid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "totalinterestoustanding"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "totalcomissionoutstanding"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "hploanpurpose"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "reimburseamount"
      parameters = {}
      type       = "decimal(18,0)"
    }
    columns {
      comment    = null
      name       = "rollover"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "max_maturitydate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "capitalisation"
      parameters = {}
      type       = "string"
    }

    ser_de_info {
      name = null
      parameters = {
        "serialization.format" = "1"
      }
      serialization_library = "org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe"
    }
  }
}

resource "aws_glue_catalog_table" "prod_t24_branches" {
  catalog_id    = "140023401698"
  database_name = "cb-bank-poc-catalog-db"
  description   = null
  name          = "prod_t24_branches"
  owner         = "owner"
  parameters = {
    "CRAWL_RUN_ID"                     = "2ac9a287-fd50-4fc6-82a1-83d1a614c97f"
    "CrawlerSchemaDeserializerVersion" = "1.0"
    "CrawlerSchemaSerializerVersion"   = "1.0"
    "UPDATED_BY_CRAWLER"               = "prod_crawler"
    "averageRecordSize"                = "218"
    "classification"                   = "parquet"
    "compressionType"                  = "none"
    "objectCount"                      = "20"
    "recordCount"                      = "254"
    "sizeKey"                          = "75130"
    "typeOfData"                       = "file"
  }
  region             = "ap-southeast-1"
  retention          = 0
  table_type         = "EXTERNAL_TABLE"
  view_expanded_text = null
  view_original_text = null

  storage_descriptor {
    additional_locations = []
    bucket_columns       = []
    compressed           = false
    input_format         = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat"
    location             = "s3://production-poc-datalake-cb-bank/t24_branches/"
    number_of_buckets    = -1
    output_format        = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat"
    parameters = {
      "CRAWL_RUN_ID"                     = "2ac9a287-fd50-4fc6-82a1-83d1a614c97f"
      "CrawlerSchemaDeserializerVersion" = "1.0"
      "CrawlerSchemaSerializerVersion"   = "1.0"
      "UPDATED_BY_CRAWLER"               = "prod_crawler"
      "averageRecordSize"                = "218"
      "classification"                   = "parquet"
      "compressionType"                  = "none"
      "objectCount"                      = "20"
      "recordCount"                      = "254"
      "sizeKey"                          = "75130"
      "typeOfData"                       = "file"
    }
    stored_as_sub_directories = false

    columns {
      comment    = null
      name       = "t24branchid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "noncustomerbranchid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "branchcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "branchname"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "mnemonic"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "region"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "zone"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "regionalhead"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "branchtype"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "regioncode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "zonehead"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "sap_branchcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "branchnamemm"
      parameters = {}
      type       = "string"
    }

    ser_de_info {
      name = null
      parameters = {
        "serialization.format" = "1"
      }
      serialization_library = "org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe"
    }
  }
}

resource "aws_glue_catalog_table" "raw_account_closed" {
  catalog_id    = "140023401698"
  database_name = "cb-bank-poc-catalog-db"
  description   = null
  name          = "raw_account_closed"
  owner         = "owner"
  parameters = {
    "CRAWL_RUN_ID"                     = "e975074c-5ee4-497c-b52c-cd2010415bfc"
    "CrawlerSchemaDeserializerVersion" = "1.0"
    "CrawlerSchemaSerializerVersion"   = "1.0"
    "UPDATED_BY_CRAWLER"               = "raw_crawler"
    "averageRecordSize"                = "96"
    "classification"                   = "parquet"
    "compressionType"                  = "none"
    "objectCount"                      = "45556"
    "partition_filtering.enabled"      = "true"
    "recordCount"                      = "194220"
    "sizeKey"                          = "51095937"
    "typeOfData"                       = "file"
  }
  region             = "ap-southeast-1"
  retention          = 0
  table_type         = "EXTERNAL_TABLE"
  view_expanded_text = null
  view_original_text = null

  partition_index {
    index_name = "crawler_partition_index"
    keys = [
      "year",
      "month",
      "day",
    ]
  }

  partition_keys {
    comment = null
    name    = "year"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "month"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "day"
    type    = "string"
  }

  storage_descriptor {
    additional_locations = []
    bucket_columns       = []
    compressed           = false
    input_format         = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat"
    location             = "s3://raw-poc-datalake-cb-bank/account_closed/"
    number_of_buckets    = -1
    output_format        = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat"
    parameters = {
      "CRAWL_RUN_ID"                     = "e975074c-5ee4-497c-b52c-cd2010415bfc"
      "CrawlerSchemaDeserializerVersion" = "1.0"
      "CrawlerSchemaSerializerVersion"   = "1.0"
      "UPDATED_BY_CRAWLER"               = "raw_crawler"
      "averageRecordSize"                = "96"
      "classification"                   = "parquet"
      "compressionType"                  = "none"
      "objectCount"                      = "45556"
      "partition_filtering.enabled"      = "true"
      "recordCount"                      = "194220"
      "sizeKey"                          = "51095937"
      "typeOfData"                       = "file"
    }
    stored_as_sub_directories = false

    columns {
      comment    = null
      name       = "closingdate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "customerid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "accountnumber"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "ccy"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "closingbalance"
      parameters = {}
      type       = "decimal(18,2)"
    }
    columns {
      comment    = null
      name       = "branchcode"
      parameters = {}
      type       = "string"
    }

    ser_de_info {
      name = null
      parameters = {
        "serialization.format" = "1"
      }
      serialization_library = "org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe"
    }
  }
}

resource "aws_glue_catalog_table" "raw_fbnk_account" {
  catalog_id    = "140023401698"
  database_name = "cb-bank-poc-catalog-db"
  description   = null
  name          = "raw_fbnk_account"
  owner         = "owner"
  parameters = {
    "CRAWL_RUN_ID"                     = "5d5d7268-2def-4f87-8195-656a993db5d9"
    "CrawlerSchemaDeserializerVersion" = "1.0"
    "CrawlerSchemaSerializerVersion"   = "1.0"
    "UPDATED_BY_CRAWLER"               = "raw_crawler"
    "averageRecordSize"                = "3783"
    "classification"                   = "parquet"
    "compressionType"                  = "none"
    "objectCount"                      = "20"
    "partition_filtering.enabled"      = "true"
    "recordCount"                      = "3900623"
    "sizeKey"                          = "2751902911"
    "typeOfData"                       = "file"
  }
  region             = "ap-southeast-1"
  retention          = 0
  table_type         = "EXTERNAL_TABLE"
  view_expanded_text = null
  view_original_text = null

  partition_index {
    index_name = "crawler_partition_index"
    keys = [
      "year",
      "month",
      "day",
    ]
  }

  partition_keys {
    comment = null
    name    = "year"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "month"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "day"
    type    = "string"
  }

  storage_descriptor {
    additional_locations = []
    bucket_columns       = []
    compressed           = false
    input_format         = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat"
    location             = "s3://raw-poc-datalake-cb-bank/fbnk_account/"
    number_of_buckets    = -1
    output_format        = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat"
    parameters = {
      "CRAWL_RUN_ID"                     = "5d5d7268-2def-4f87-8195-656a993db5d9"
      "CrawlerSchemaDeserializerVersion" = "1.0"
      "CrawlerSchemaSerializerVersion"   = "1.0"
      "UPDATED_BY_CRAWLER"               = "raw_crawler"
      "averageRecordSize"                = "3783"
      "classification"                   = "parquet"
      "compressionType"                  = "none"
      "objectCount"                      = "20"
      "partition_filtering.enabled"      = "true"
      "recordCount"                      = "3900623"
      "sizeKey"                          = "2751902911"
      "typeOfData"                       = "file"
    }
    stored_as_sub_directories = false

    columns {
      comment    = null
      name       = "recid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "xmlrecord"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cobdate"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "remark"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cobdate_parsed"
      parameters = {}
      type       = "date"
    }

    ser_de_info {
      name = null
      parameters = {
        "serialization.format" = "1"
      }
      serialization_library = "org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe"
    }
  }
}

resource "aws_glue_catalog_table" "raw_fbnk_customer" {
  catalog_id    = "140023401698"
  database_name = "cb-bank-poc-catalog-db"
  description   = null
  name          = "raw_fbnk_customer"
  owner         = "owner"
  parameters = {
    "CRAWL_RUN_ID"                     = "4de083ff-f4b2-428b-bc7b-d6161d7b52de"
    "CrawlerSchemaDeserializerVersion" = "1.0"
    "CrawlerSchemaSerializerVersion"   = "1.0"
    "UPDATED_BY_CRAWLER"               = "raw_crawler"
    "averageRecordSize"                = "864"
    "classification"                   = "parquet"
    "compressionType"                  = "none"
    "objectCount"                      = "20"
    "partition_filtering.enabled"      = "true"
    "recordCount"                      = "2957759"
    "sizeKey"                          = "441575924"
    "typeOfData"                       = "file"
  }
  region             = "ap-southeast-1"
  retention          = 0
  table_type         = "EXTERNAL_TABLE"
  view_expanded_text = null
  view_original_text = null

  partition_index {
    index_name = "crawler_partition_index"
    keys = [
      "year",
      "month",
      "day",
    ]
  }

  partition_keys {
    comment = null
    name    = "year"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "month"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "day"
    type    = "string"
  }

  storage_descriptor {
    additional_locations = []
    bucket_columns       = []
    compressed           = false
    input_format         = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat"
    location             = "s3://raw-poc-datalake-cb-bank/fbnk_customer/"
    number_of_buckets    = -1
    output_format        = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat"
    parameters = {
      "CRAWL_RUN_ID"                     = "4de083ff-f4b2-428b-bc7b-d6161d7b52de"
      "CrawlerSchemaDeserializerVersion" = "1.0"
      "CrawlerSchemaSerializerVersion"   = "1.0"
      "UPDATED_BY_CRAWLER"               = "raw_crawler"
      "averageRecordSize"                = "864"
      "classification"                   = "parquet"
      "compressionType"                  = "none"
      "objectCount"                      = "20"
      "partition_filtering.enabled"      = "true"
      "recordCount"                      = "2957759"
      "sizeKey"                          = "441575924"
      "typeOfData"                       = "file"
    }
    stored_as_sub_directories = false

    columns {
      comment    = null
      name       = "recid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "xmlrecord"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cobdate"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cobdate_parsed"
      parameters = {}
      type       = "date"
    }

    ser_de_info {
      name = null
      parameters = {
        "serialization.format" = "1"
      }
      serialization_library = "org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe"
    }
  }
}

resource "aws_glue_catalog_table" "raw_loananddeposit" {
  catalog_id    = "140023401698"
  database_name = "cb-bank-poc-catalog-db"
  description   = null
  name          = "raw_loananddeposit"
  owner         = "owner"
  parameters = {
    "CRAWL_RUN_ID"                     = "4de083ff-f4b2-428b-bc7b-d6161d7b52de"
    "CrawlerSchemaDeserializerVersion" = "1.0"
    "CrawlerSchemaSerializerVersion"   = "1.0"
    "UPDATED_BY_CRAWLER"               = "raw_crawler"
    "averageRecordSize"                = "306"
    "classification"                   = "parquet"
    "compressionType"                  = "none"
    "objectCount"                      = "560"
    "partition_filtering.enabled"      = "true"
    "recordCount"                      = "1422565"
    "sizeKey"                          = "180136816"
    "typeOfData"                       = "file"
  }
  region             = "ap-southeast-1"
  retention          = 0
  table_type         = "EXTERNAL_TABLE"
  view_expanded_text = null
  view_original_text = null

  partition_index {
    index_name = "crawler_partition_index"
    keys = [
      "year",
      "month",
      "day",
    ]
  }

  partition_keys {
    comment = null
    name    = "year"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "month"
    type    = "string"
  }
  partition_keys {
    comment = null
    name    = "day"
    type    = "string"
  }

  storage_descriptor {
    additional_locations = []
    bucket_columns       = []
    compressed           = false
    input_format         = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat"
    location             = "s3://raw-poc-datalake-cb-bank/LoanAndDeposit/"
    number_of_buckets    = -1
    output_format        = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat"
    parameters = {
      "CRAWL_RUN_ID"                     = "4de083ff-f4b2-428b-bc7b-d6161d7b52de"
      "CrawlerSchemaDeserializerVersion" = "1.0"
      "CrawlerSchemaSerializerVersion"   = "1.0"
      "UPDATED_BY_CRAWLER"               = "raw_crawler"
      "averageRecordSize"                = "306"
      "classification"                   = "parquet"
      "compressionType"                  = "none"
      "objectCount"                      = "560"
      "partition_filtering.enabled"      = "true"
      "recordCount"                      = "1422565"
      "sizeKey"                          = "180136816"
      "typeOfData"                       = "file"
    }
    stored_as_sub_directories = false

    columns {
      comment    = null
      name       = "cobdate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "category"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "categorydes"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cbloandesc"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "cbsubproduct"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "crossrefno"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "industry"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "sectorid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "customerid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "customername"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "nrcnumber"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "interestrate"
      parameters = {}
      type       = "decimal(18,2)"
    }
    columns {
      comment    = null
      name       = "penaltyrate"
      parameters = {}
      type       = "decimal(18,2)"
    }
    columns {
      comment    = null
      name       = "branchcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "pilot"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "accountnumber"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "accountcontract"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "ccy"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "approvedamount"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "cbsubperiod"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "valuedate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "maturitydate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "contractstatus"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "outstandingamount"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "nextrepaymentdate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "nextmonthprincipal"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "nextmonthinterest"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "nextmonthcommamt"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "nextmonthchgamt"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "totalinterestprincipal"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "totprincipaloutstanding"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pdprincipal"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pdstatus"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "pdinterest"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pdcommission"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pdcharges"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "latefees"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pastdueamt"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "pddays"
      parameters = {}
      type       = "int"
    }
    columns {
      comment    = null
      name       = "pdfrequency"
      parameters = {}
      type       = "int"
    }
    columns {
      comment    = null
      name       = "address"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "mobilenumber"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "emailid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "totalinterestoustanding"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "totalcomissionoutstanding"
      parameters = {}
      type       = "decimal(19,2)"
    }
    columns {
      comment    = null
      name       = "hploanpurpose"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "reimburseamount"
      parameters = {}
      type       = "decimal(18,0)"
    }
    columns {
      comment    = null
      name       = "rollover"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "max_maturitydate"
      parameters = {}
      type       = "date"
    }
    columns {
      comment    = null
      name       = "capitalisation"
      parameters = {}
      type       = "string"
    }

    ser_de_info {
      name = null
      parameters = {
        "serialization.format" = "1"
      }
      serialization_library = "org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe"
    }
  }
}

resource "aws_glue_catalog_table" "raw_t24branches" {
  catalog_id    = "140023401698"
  database_name = "cb-bank-poc-catalog-db"
  description   = null
  name          = "raw_t24branches"
  owner         = "owner"
  parameters = {
    "CRAWL_RUN_ID"                     = "4de083ff-f4b2-428b-bc7b-d6161d7b52de"
    "CrawlerSchemaDeserializerVersion" = "1.0"
    "CrawlerSchemaSerializerVersion"   = "1.0"
    "UPDATED_BY_CRAWLER"               = "raw_crawler"
    "averageRecordSize"                = "215"
    "classification"                   = "parquet"
    "compressionType"                  = "none"
    "objectCount"                      = "20"
    "recordCount"                      = "254"
    "sizeKey"                          = "75123"
    "typeOfData"                       = "file"
  }
  region             = "ap-southeast-1"
  retention          = 0
  table_type         = "EXTERNAL_TABLE"
  view_expanded_text = null
  view_original_text = null

  storage_descriptor {
    additional_locations = []
    bucket_columns       = []
    compressed           = false
    input_format         = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat"
    location             = "s3://raw-poc-datalake-cb-bank/T24Branches/"
    number_of_buckets    = -1
    output_format        = "org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat"
    parameters = {
      "CRAWL_RUN_ID"                     = "4de083ff-f4b2-428b-bc7b-d6161d7b52de"
      "CrawlerSchemaDeserializerVersion" = "1.0"
      "CrawlerSchemaSerializerVersion"   = "1.0"
      "UPDATED_BY_CRAWLER"               = "raw_crawler"
      "averageRecordSize"                = "215"
      "classification"                   = "parquet"
      "compressionType"                  = "none"
      "objectCount"                      = "20"
      "recordCount"                      = "254"
      "sizeKey"                          = "75123"
      "typeOfData"                       = "file"
    }
    stored_as_sub_directories = false

    columns {
      comment    = null
      name       = "t24branchid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "noncustomerbranchid"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "branchcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "branchname"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "mnemonic"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "region"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "zone"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "regionalhead"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "branchtype"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "regioncode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "zonehead"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "sap_branchcode"
      parameters = {}
      type       = "string"
    }
    columns {
      comment    = null
      name       = "branchnamemm"
      parameters = {}
      type       = "string"
    }

    ser_de_info {
      name = null
      parameters = {
        "serialization.format" = "1"
      }
      serialization_library = "org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe"
    }
  }
}
