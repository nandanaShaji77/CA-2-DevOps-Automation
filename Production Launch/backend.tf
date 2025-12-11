terraform {
  backend "s3" {
    bucket         = "jupiternandana-terraform-state-bucket"
    key            = "prod/webserver/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "jupiternandana-77-terraform-lock-table"
    encrypt        = true
  }
}
