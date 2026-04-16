data "aws_ssm_parameter" "docdb_username" {
  name = "/vera/master_username"
}

data "aws_ssm_parameter" "docdb_password" {
  name = "/vera/master_password"
  with_decryption = true
}




module "vera_documentdb" {
  source                 = "./modules/documentdb"  # New module path
  cust_name              = var.cust_name
  env                    = var.env
  
  # DocumentDB-specific parameters
  cluster_identifier     = local.docdb.vera.cluster_identifier 
  engine_version         = local.docdb.vera.engine_version
  instance_count         = var.instance_count
  instance_class         = var.instance_class
  #database_name          = "${var.cust_name}_hrms_docdb"  # Database name for DocumentDB

    # Subnet and security group configuration
    db_subnet_group_name   = aws_docdb_subnet_group.docdb_subnet.name  # Use the DocumentDB subnet group
    vpc_security_group_ids = [aws_security_group.docdb_sg.id]   # New SG for DocumentDB
    vpc_id                 = local.vpc_id
    subnet_ids             = local.database_subnet_ids  # Use database subnets
    availability_zones     = var.availability_zones  # Use all AZs in the region
    master_username        = data.aws_ssm_parameter.docdb_username.value
    master_password        = data.aws_ssm_parameter.docdb_password.value




    parameter_group_family =  "docdb4.0"  # DocumentDB parameter group family
    instance_identifier =  local.docdb.vera.instance_identifier
    port                   =  local.docdb.vera.port
  
  # Encryption/backups
  storage_encrypted      = var.storage_encrypted
  kms_key_id             = var.kms_key_id
  backup_retention_period = var.backup_retention_period
  skip_final_snapshot    = var.skip_final_snapshot
  deletion_protection    = var.deletion_protection

  
  # Monitoring
  cloudwatch_logs_exports = var.cloudwatch_logs_exports
  
  tags                   = merge(local.tags, { 
    Service = "vera-documentdb" 
  })
}







