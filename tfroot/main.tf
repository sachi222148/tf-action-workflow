terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.11.0"
    }
  }
  cloud {

    organization = "ailiya"

    workspaces {
      name = "tfcli"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

module "ashish_module" {
  source     = "app.terraform.io/ailiya/vpccreation/aws"
  version = "1.0.0"
  cidr_block = "10.0.0.0/16"
}
