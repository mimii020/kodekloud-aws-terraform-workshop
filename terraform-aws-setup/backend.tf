terraform {
    backend "s3" {
      bucket = "my-terraform-state-johndoe123"
      key = "terraform-state-file"
      region = "us-east-1"
    }  
}