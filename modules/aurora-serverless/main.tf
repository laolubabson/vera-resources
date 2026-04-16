resource "aws_rds_cluster" "aurora_cluster" {
  cluster_identifier     = "${var.cust_name}-${var.cluster_identifier}-${var.env}"
  engine                 = var.engine
  engine_mode            = var.engine_mode
  engine_version         = var.engine_version
  database_name          = var.database_name
  db_subnet_group_name   = var.db_subnet_group_name     #aws_db_subnet_group.aurora_cluster_subnets.name
  vpc_security_group_ids = [var.vpc_security_group_ids] #aws_security_group.aurora_cluster_sg.id
  master_username        = var.master_username
  master_password        = var.master_password
  port                   = var.port
  availability_zones     = var.availability_zones
  storage_encrypted      = var.storage_encrypted
  kms_key_id             = var.kms_key_id
  deletion_protection    = var.deletion_protection
  skip_final_snapshot    = var.skip_final_snapshot 
  tags                   = var.tags

  serverlessv2_scaling_configuration {
    min_capacity = var.min_capacity
    max_capacity = var.max_capacity
  }
  lifecycle {
    ignore_changes = [availability_zones]
  }
}

resource "aws_rds_cluster_instance" "aurora_cluster_instance" {
  cluster_identifier   = aws_rds_cluster.aurora_cluster.cluster_identifier
  identifier           = "${var.cust_name}-${var.instance_identifier}-${var.env}"
  instance_class       = "db.serverless"
  engine               = aws_rds_cluster.aurora_cluster.engine
  engine_version       = aws_rds_cluster.aurora_cluster.engine_version
  db_subnet_group_name = aws_rds_cluster.aurora_cluster.db_subnet_group_name
  tags                 = var.tags
}


