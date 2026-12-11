terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.73.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "2.9.1"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "4.4.2"
    }
  }
  required_version = ">= 1.5"
}
