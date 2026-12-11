variable "repository_name" {
  type        = string
  description = "The name of your GIT repository"
}

variable "kms_master_key_id" {
  type        = string
  description = "The ARN of the KMS key used to encrypt the repository"
}

variable "approver_role" {
  type        = string
  description = "ARN of the role that approves pull requests"
}
