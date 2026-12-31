terraform {
  required_version = ">= 1.10"

  backend "s3" {
    bucket       = "<YOUR_BUCKET>"
    key          = "oidc-demo/terraform.tfstate"
    region       = "us-east-1" # must be the bucket's region
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# No access_key / secret_key: it reads the temporary env variables
provider "aws" {
  region = "us-east-1"
}

resource "aws_ssm_parameter" "demo" {
  name  = "/oidc-demo/hello"
  type  = "String"
  value = "deployed-by-github-actions"
}
