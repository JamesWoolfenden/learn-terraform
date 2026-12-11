variable "common_tags" {
  description = "This is to help you add tags to your cloud objects"
  type        = map(any)
}

variable "vpc_id" {
  description = "The VPC the database security group is created in"
  type        = string
}
