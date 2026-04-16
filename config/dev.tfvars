# project                   = "veraEKS"
# owner                     = "vera"
region                    = "eu-west-1"
account_id                = "123456789123"
deploy_role               = "vera-deployment-role"
env                       = "dev"
cust_name                 = "vera"
private_cidrs              = ["10.80.10.0/24", "10.80.11.0/24"]
public_cidrs               = ["10.80.0.0/24", "10.80.1.0/24"]
database_cidrs            =  ["10.80.12.0/24", "10.80.13.0/24"]
elasticache_subnets       =  ["10.80.14.0/24", "10.80.15.0/24"]

