provider "aws" {
  region     = "us-east-1"
  access_key = var.aws_access_key
  secret_key = var.aws_secret_key
}

variable "aws_access_key" {
  description = "AWS access key for provider"
  type        = string
}

variable "aws_secret_key" {
  description = "AWS secret key for provider"
  type        = string
  sensitive   = true
}

terraform {
  backend "s3" {
    bucket = "my-terraform-state-bucket-d8e6365d3222"
    region = "us-east-1"
    key = "envs/prod/terraform.tfstate"
    encrypt = true
    dynamodb_table = "my-lock-table"
  }
  
}
 