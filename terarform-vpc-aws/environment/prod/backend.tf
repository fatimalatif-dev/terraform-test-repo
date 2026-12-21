terraform {
  backend "s3" {
    bucket         = "my-org-terraform-state-bucket-us-east-1" # Must match bootstrap bucket
    key            = "prod/vpc/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-locks"
    encrypt        = true
  }
}