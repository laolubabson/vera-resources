locals {
  tags = {
    Environment = var.env
    Repository  = "vera-resources"
    map-migrated = "migZ10ZHTZ67R"
  }

  vpc_id             = data.terraform_remote_state.vpc_infra.outputs.vpc_id
  public_subnet_ids  = data.terraform_remote_state.vpc_infra.outputs.public_subnets
  private_subnet_ids = data.terraform_remote_state.vpc_infra.outputs.private_subnets
  database_subnet_ids  = data.terraform_remote_state.vpc_infra.outputs.database_subnets
  #elasticache_subnet_ids = data.terraform_remote_state.vpc_infra.outputs.elasticache_subnets
  vpc_security_group_ids = data.terraform_remote_state.backend.outputs.asg_sg_id

  # rds = {
  #   hrms = {
  #     cluster_identifier  = "hrms-aurora-cluster"
  #     instance_identifier = "hrms-db"
  #     engine              = "aurora-postgresql"
  #     engine_version      = "16.4"
  #     database_name       = "${var.cust_name}_hrms_db"
  #     port                = 5432
  #   }
  #   rms = {
  #     cluster_identifier  = "rms-aurora-cluster"
  #     instance_identifier = "rms-db"
  #     engine              = "aurora-mysql"
  #     engine_version      = "8.0.mysql_aurora.3.05.2"
  #     database_name       = "${var.cust_name}_rms_db"
  #     port                = 3306
  #   }
  # }

   # DocumentDB-specific configurations
  docdb = {
    vera = {
      cluster_identifier  = "docdb-cluster"  # Base name for the cluster
      instance_identifier = "docdb-instance"  # Base name for instances
      engine_version      = "5.0.0"  # DocumentDB engine version
      port               = 27017  # Default MongoDB port
      
      # Instance configuration
      instance_class     = var.env == "prod" ? "db.t3.medium" : "db.t3.medium"
      instance_count     = var.env == "prod" ? 1 : 1  # Production HA setup
      
      # Backup retention (longer for production)
      backup_retention = var.env == "prod" ? 14 : 7
    }
  }




}

data "aws_availability_zones" "azs" {}



