variable "name" {
  description = "Name prefix for the network and subnetwork"
  type        = string
}

variable "ip_cidr_range" {
  description = "The primary IP range of the subnetwork"
  type        = string
  default     = "10.2.0.0/16"
}

variable "region" {
  description = "The region the subnetwork is created in"
  type        = string
  default     = "us-central1"
}

variable "project" {
  description = "The GCP project the resources are created in"
  type        = string
  default     = "examplea"
}
