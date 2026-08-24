terraform {
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# Bucket S3 para armazenamento de artefatos
resource "aws_s3_bucket" "pipeline_artifacts" {
  bucket_prefix = "devops-fase1-artifacts-"
  force_destroy = true

  tags = {
    Environment = "Dev"
    Project     = "DevOps-Fase1"
  }
}

# Security Group para a aplicação
resource "aws_security_group" "app_sg" {
  name        = "app_security_group"
  description = "Controle de trafego para API Flask"

  ingress {
    description = "Acesso HTTP"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
