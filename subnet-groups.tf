# resource "aws_db_subnet_group" "aurora_cluster_subnets" {
#   name       = "${var.cust_name}-aurora-cluster-subnets"
#   subnet_ids = local.private_subnet_ids
#   tags       = local.tags
# }

# resource "aws_elasticache_subnet_group" "elasticache_subnet" {
#   name = "${var.cust_name}-elasticache-subnet-group"
#   subnet_ids = local.elasticache_subnet_ids
#   tags = local.tags
# }

resource "aws_docdb_subnet_group" "docdb_subnet" {
  name       = "${var.cust_name}-docdb-subnet-group"
  subnet_ids = local.database_subnet_ids
  tags       = local.tags
}


