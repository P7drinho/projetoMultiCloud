resource "random_string" "aws_suffix" {
  length  = 4
  upper   = false
  lower   = true
  numeric = true
  special = false
}

resource "aws_s3_bucket" "streaming_raw_data" {
  bucket        = "techfusion-streaming-raw-${random_string.aws_suffix.result}"
  force_destroy = true

  tags = local.common_tags
}

resource "aws_dynamodb_table" "streaming_sessions" {
  name         = "techfusion-streaming-sessions"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "session_id"

  attribute {
    name = "session_id"
    type = "S"
  }

  tags = local.common_tags
}
