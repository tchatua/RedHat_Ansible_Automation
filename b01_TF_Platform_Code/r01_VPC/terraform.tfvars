################################################################################
# General Configuration
######################################################################
buisness_division = "Genesis"
environment = "dev"
profile = "default"
location = "us-east-2"

# VPC
vpc_name = "vpc"
vpc_cidr = "10.0.0.0/16"

azs = [
  "us-east-2a",
  "us-east-2b",
  "us-east-2c"
]

public_subnets = [
  "10.0.1.0/24",
  "10.0.2.0/24",
  "10.0.3.0/24"
]

private_subnets = [
  "10.0.11.0/24",
  "10.0.12.0/24",
  "10.0.13.0/24"
]

# database_subnets = [
#   "10.0.21.0/24",
#   "10.0.22.0/24",
#   "10.0.23.0/24"
# ]