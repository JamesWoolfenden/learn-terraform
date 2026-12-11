resource "aws_db_instance" "employee" {
  allocated_storage                   = 20
  engine                              = "mysql"
  engine_version                      = "8.0"
  instance_class                      = "db.t3.micro"
  db_name                             = "employee"
  identifier                          = "employee"
  parameter_group_name                = "default.mysql8.0"
  manage_master_user_password         = true
  skip_final_snapshot                 = true
  publicly_accessible                 = false
  storage_type                        = "gp3"
  storage_encrypted                   = true
  username                            = "Sleepycat"
  vpc_security_group_ids              = [aws_security_group.employee.id]
  iam_database_authentication_enabled = true
  auto_minor_version_upgrade          = true
  backup_retention_period             = 7
  deletion_protection                 = true
  copy_tags_to_snapshot               = true
  enabled_cloudwatch_logs_exports     = ["error"]
  tags                                = var.common_tags
}
