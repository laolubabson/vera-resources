# default
provider "aws" {
  region = var.region
  assume_role {
    role_arn = "arn:aws:iam::${var.account_id}:role/${var.deploy_role}"
  }

}

terraform {
  backend "s3" {
    encrypt = true

    bucket         = "tela-terraform-remote-state"
    dynamodb_table = "tela-terraform-locks"
    region         = "eu-west-1"
    key            = "tela-resources/{{env}}/terraform.tfstate"
    kms_key_id     = "arn:aws:kms:eu-west-1:463886700031:key/536c03f9-bd3b-49d8-b5d4-770de14f7e21"
  }
}

data "terraform_remote_state" "vpc_infra" {
  backend = "s3"

  config = {
    bucket = "tela-terraform-remote-state"
    key    = "tela-vpc-infra/${var.env}/terraform.tfstate"
    region = "eu-west-1"
  }
}

data "terraform_remote_state" "backend" {
  backend = "s3"
  config = {
    bucket = "tela-terraform-remote-state"
    key    = "tela-backend-repo/${var.env}/terraform.tfstate"
    region = "eu-west-1"
  }
}

