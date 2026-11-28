terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "meridian-terraform-state-production"
    key          = "ledgerline/production.tfstate"
    region       = "eu-central-1"
    kms_key_id   = "alias/terraform-state"
    encrypt      = true
    use_lockfile = true
  }
}

locals {
  # Meridian Capital tagging standard (STD-4) and tier classification (Tier 2)
  tags = {
    app              = "ledgerline"
    env              = var.environment
    owner            = "payments-engineering"
    data-sensitivity = "client-financial"
    tier             = "2"
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = local.tags
  }
}
