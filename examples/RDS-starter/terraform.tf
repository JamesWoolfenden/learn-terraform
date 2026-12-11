terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.73.0"
    }
    http = {
      source  = "hashicorp/http"
      version = "3.6.3"
    }
  }
  required_version = ">= 1.5"
}
