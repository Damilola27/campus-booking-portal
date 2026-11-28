terraform {
  required_version = ">= 1.10"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
  backend "s3" {
    bucket       = "campus-booking-tfstate-dam123"
    key          = "prod/terraform.tfstate"
    region       = "eu-north-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = var.region
  default_tags {
    tags = {
      Project = "campus-booking"
      Env     = var.env
    }
  }
}

variable "region" {
  type = string
}

variable "env" {
  type    = string
  default = "prod"
}

variable "suffix" {
  type = string
}

variable "alert_email" {
  type = string
}
