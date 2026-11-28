resource "aws_resourcegroups_group" "rg" {
  name = "campus-booking-${var.env}"
  resource_query {
    query = jsonencode({
      ResourceTypeFilters = ["AWS::AllSupported"]
      TagFilters = [
        { Key = "Project", Values = ["campus-booking"] },
        { Key = "Env", Values = [var.env] }
      ]
    })
  }
}

resource "aws_dynamodb_table" "bookings" {
  name         = "bookings-${var.env}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "resourceId"
  range_key    = "slotStart"

  attribute {
    name = "resourceId"
    type = "S"
  }
  attribute {
    name = "slotStart"
    type = "S"
  }
}
