terraform {
  required_version = ">= 1.10.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.60"
    }
  }
  backend "s3" {
    bucket       = "acs730-tfstate-656614606275"
    key          = "assignment1/staging/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "us-east-1"
  default_tags {
    tags = {
      Course      = "ACS730"
      Lab         = "assignment1"
      Owner       = "dajimoko"
      Environment = "staging"
    }
  }
}

module "app" {
  source        = "../modules"
  environment   = "staging"
  owner         = "dajimoko"
  vpc_cidr      = "10.43.0.0/16"
  instance_type = "t3.micro"
  public_subnets = {
    a = { cidr_block = "10.43.1.0/24", az_index = 0 }
    b = { cidr_block = "10.43.2.0/24", az_index = 1 }
  }
}

output "web_url" {
  value = module.app.web_url
}

output "vpc_id" {
  value = module.app.vpc_id
}
