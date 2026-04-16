# Variables for DocumentDB module
variable "cust_name" {}
variable "env" {}
variable "cluster_identifier" {}
variable "vpc_id" {}
variable "subnet_ids" {}
variable "master_username" {}
variable "master_password" {}
variable "availability_zones" {}
variable "instance_class" {
    description = "Instance type for DocumentDB nodes"
    type        = string
    default     = "db.r5.large"
}
variable "instance_count" {
    description = "Number of DocumentDB instances to create"
    type        = number
    default     = 1
}
#variable "allowed_cidr_blocks" {}
#variable "allowed_security_group_ids" {}
variable "vpc_security_group_ids" {}
variable "backup_retention_period" {
    description = "Days to retain backups (1-35)"
    type        = number
    default     = 7
}
variable "preferred_backup_window" {
    description = "Time window for backups (UTC)"
    type        = string
    default     = "07:00-09:00"
}
variable "preferred_maintenance_window" {
    description = "Time window for maintenance (UTC)"
    type        = string
    default     = "Mon:04:00-Mon:05:00"
}
variable "skip_final_snapshot" {}
variable "port" {
    description = "Port for DocumentDB"
    type        = number
    default     = 27017
}
variable "storage_encrypted" {}
variable "kms_key_id" {}
variable "enable_cloudwatch_logs" {
    description = "Enable CloudWatch logs"
    type        = bool
    default     = true
}
variable "cloudwatch_logs_exports" {
    description = "List of log types to export to CloudWatch"
    type        = list(string)
    default     = ["audit", "profiler"]
}
variable "engine_version" {}
variable "parameter_group_family" {}
variable "deletion_protection" {}
variable "tags" {}
variable "db_subnet_group_name" {}
variable "instance_identifier" {}


