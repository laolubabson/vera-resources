variable "region" {}

variable "account_id" {}

variable "cust_name" {}

variable "deploy_role" {}

variable "env" {}

######AURORA#######
variable "engine_mode"{
  default = "provisioned"
}
variable "availability_zones" {
  default = ["eu-west-1a", "eu-west-1b"]
}
variable "storage_encrypted" {
  default = true
}
variable "deletion_protection" {
  default = false
}
variable "skip_final_snapshot" {
  default = true
}
variable "kms_key_id" {
  default = ""
}
variable "private_cidrs" {}
variable "public_cidrs" {}
variable "database_cidrs" {}
variable "instance_count" {
  default = 2
}
variable "instance_class" {
  default = "db.t3.medium"
}
variable "allowed_cidr_blocks" {
  default = ["0.0.0.0/0"]
}
variable "allowed_security_group_ids" {
  default = []
  }
  variable "cluster_identifier" {
    default = ""
      }
variable "engine_version" {
  default = "4.0.0"
}
variable "parameter_group_family" {
  default = "docdb4.0"
}
variable "backup_retention_period" {
  default = 7
}

variable "preferred_backup_window" {
  default = "07:00-09:00"
}
variable "preferred_maintenance_window" {
  default = "Mon:04:00-Mon:05:00"
}
variable cloudwatch_logs_exports {
  default = ["audit", "profiler"]
}


