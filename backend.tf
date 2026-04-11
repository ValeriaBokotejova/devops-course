terraform {
  backend "s3" {
    bucket         = "devops-tf-state-lesson5-2026-0411-xyz"
    key            = "lesson-5/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}