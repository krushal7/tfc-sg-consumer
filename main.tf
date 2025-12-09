terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

data "aws_vpc" "default" {
  default = true
}

module "demo_sg" {
  source  = "app.terraform.io/HClTerraform/sg-demo/aws"
  version = "0.0.1"

  name        = "tfc-private-registry-demo-sg"
  vpc_id      = data.aws_vpc.default.id
  description = "Demo SG"

  ingress_cidr_blocks = ["0.0.0.0/0"]
}
