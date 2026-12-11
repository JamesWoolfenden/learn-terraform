module "codecommit" {
  source            = "git::https://github.com/JamesWoolfenden/terraform-aws-codecommit.git?ref=43261f0239bd1010bd4cb7d01ae17f9e6d65ea35" #v0.3.67
  repository_name   = var.repository_name
  kms_master_key_id = var.kms_master_key_id
  approver_role     = var.approver_role
}
