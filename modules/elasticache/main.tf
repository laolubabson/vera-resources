# resource "aws_elasticache_cluster" "elasticache" {
#   cluster_id         = var.cluster_name
#   engine             = var.engine
#   node_type          = var.node_type
#   num_cache_nodes    = var.num_cache_nodes
#   parameter_group_name = var.parameter_group_name
#   subnet_group_name  = var.subnet_group_name
#   security_group_ids = [var.security_group_ids]
#   tags               = var.tags
# }

resource "aws_elasticache_replication_group" "elasticache" {
  replication_group_id       = var.cluster_name
  description                = "Replication group for ${var.cluster_name}"
  node_type                  = var.node_type
  #num_cache_clusters         = var.num_cache_nodes
  num_node_groups            = var.num_cache_nodes
  automatic_failover_enabled = var.automatic_failover_enabled
  multi_az_enabled           = var.multi_az_enabled
  cluster_mode               = var.cluster_mode
  parameter_group_name       = var.parameter_group_name
  subnet_group_name          = var.subnet_group_name
  security_group_ids         = [var.security_group_ids]
  at_rest_encryption_enabled = var.at_rest_encryption_enabled
  tags                       = var.tags

}


