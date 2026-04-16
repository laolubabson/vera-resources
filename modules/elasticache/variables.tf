variable "cluster_name" {}
variable "engine" {}
variable "node_type" {}
variable "num_cache_nodes" {}
variable "parameter_group_name" {}
variable "subnet_group_name" {}
variable "security_group_ids" {}
variable "automatic_failover_enabled" {
  default = false
}
variable "at_rest_encryption_enabled" {
  default = true
}
variable "multi_az_enabled" {
  default = false
}
variable "cluster_mode" {
  default = "disabled"
}
variable "tags" {}

