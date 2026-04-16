# DocumentDB Cluster
resource "aws_docdb_cluster" "documentdb_cluster" {
  cluster_identifier      = "${var.cust_name}-${var.cluster_identifier}-${var.env}"
  engine                  = "docdb"  # Fixed for DocumentDB
  engine_version          = var.engine_version
  master_username         = var.master_username
  master_password         = var.master_password
  port                    = var.port
  db_subnet_group_name    = var.db_subnet_group_name
  vpc_security_group_ids  = var.vpc_security_group_ids
  storage_encrypted       = var.storage_encrypted
  kms_key_id              = var.kms_key_id
  deletion_protection     = var.deletion_protection
  skip_final_snapshot     = var.skip_final_snapshot
  availability_zones      = var.availability_zones
  tags                    = var.tags
  

  # DocumentDB-specific parameters
  backup_retention_period = var.backup_retention_period
  preferred_backup_window = var.preferred_backup_window
  enabled_cloudwatch_logs_exports = var.cloudwatch_logs_exports

  lifecycle {
    ignore_changes = [availability_zones]
  }
}

# DocumentDB Cluster Instances
resource "aws_docdb_cluster_instance" "documentdb_instance" {
  count              = var.instance_count
  cluster_identifier = aws_docdb_cluster.documentdb_cluster.id
  identifier         = "${var.cust_name}-${var.instance_identifier}-${count.index + 1}-${var.env}"
  instance_class     = var.instance_class  # e.g. db.r5.large
  engine             = aws_docdb_cluster.documentdb_cluster.engine
  tags               = var.tags
}



