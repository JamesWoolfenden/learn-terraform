resource "aws_instance" "web" {
  ami           = data.aws_ssm_parameter.al2023.value
  instance_type = "t3.micro"
  tags          = var.common_tags
  key_name      = aws_key_pair.ssh.key_name
  monitoring    = true
  ebs_optimized = true

  vpc_security_group_ids = [aws_security_group.ssh.id]

  root_block_device {
    encrypted = true
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }
}
