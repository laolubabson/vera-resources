# project                   = "veraEKS"
# owner                     = "vera"
region                    = "eu-west-1"
account_id                = "123456789012"
deploy_role               = "vera-deployment-role"
env                       = "prod"
cust_name                 = "vera"
private_cidrs              = ["10.82.128.0/24", "10.82.129.0/24"]
public_cidrs               = ["10.82.0.0/24", "10.82.1.0/24"]
database_cidrs            = ["10.82.64.0/24", "10.82.65.0/24"]
elasticache_subnets       = ["10.82.132.0/24", "10.82.133.0/24"]

