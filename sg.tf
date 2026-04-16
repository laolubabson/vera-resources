# resource "aws_security_group" "mysql_sg" {
#   name        = "${var.cust_name}-mysql-sg"
#   description = "Cluster SG for MySQL RDS instance"
#   vpc_id      = local.vpc_id
#   ingress {
#     from_port   = 3306
#     to_port     = 3306
#     protocol    = "tcp"
#     cidr_blocks = concat(var.private_cidrs, var.public_cidrs)
#   }
#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#   tags = local.tags
# }

# resource "aws_security_group" "postgres_sg" {
#   name        = "${var.cust_name}-postgres-sg"
#   description = "Cluster SG for Postgres RDS instance"
#   vpc_id      = local.vpc_id
#   ingress {
#     from_port   = 5432
#     to_port     = 5432
#     protocol    = "tcp"
#     cidr_blocks = concat(var.private_cidrs, var.public_cidrs)
#   }
#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#   tags = local.tags
# }


# resource "aws_security_group" "efs_sg" {
#   name = "${var.cust_name}-efs-sg"
#   description = "SG for EFS"
#   vpc_id = local.vpc_id

#   ingress {
#     from_port = 2049
#     to_port = 2049
#     protocol = "tcp"
#     cidr_blocks = concat(var.private_cidrs, var.public_cidrs)
#   }

#   egress {
#     from_port = 0
#     to_port = 0
#     protocol = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   tags = local.tags
# }




# resource "aws_security_group" "redis_sg" {
#   name        = "${var.cust_name}-redis-sg"
#   description = "Cluster SG for Redis ElastiCache instance"
#   vpc_id      = local.vpc_id
#   ingress {
#     from_port   = 6379
#     to_port     = 6379
#     protocol    = "tcp"
#     security_groups = [local.vpc_security_group_ids]
#   }
#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#   tags = local.tags
# }



resource "aws_security_group" "docdb_sg" {
  name = "${var.cust_name}-docdb-sg"
  description = "Allow inbound to DocumentDB"
  vpc_id      =  local.vpc_id

  ingress {
    from_port   = 27017
    to_port     = 27017
    protocol    = "tcp"
    security_groups = [local.vpc_security_group_ids]
  }
  

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = local.tags
}








