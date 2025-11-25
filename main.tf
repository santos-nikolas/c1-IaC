terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.16"
    }
  }

  required_version = ">= 1.2.0"
}

provider "aws" {
  region  = "us-west-2"
}

resource "aws_instance" "app_server" {
  ami           = "ami-00f46ccd1cbfb363e"
  instance_type = "t3.micro"
  key_name = "iac-alura"

  tags = {
    Name = "Primeira Instancia"
  }
}