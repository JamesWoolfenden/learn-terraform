resource "aws_lb" "apploadbalancer" {
  #checkov:skip=CKV_AWS_91: Example code
  #checkov:skip=CKV2_AWS_28: Example code, no WAF
  name                       = "app-load-balancer"
  load_balancer_type         = "application"
  internal                   = true
  subnets                    = var.subnet_ids
  drop_invalid_header_fields = true
  enable_deletion_protection = true

  tags = var.common_tags
}
