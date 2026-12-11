variable "common_tags" {
  description = "This is to help you add tags to your cloud objects"
  type        = map(any)
}

variable "subnet_ids" {
  description = "The subnets (in at least two availability zones) the load balancer is attached to"
  type        = list(string)
}
