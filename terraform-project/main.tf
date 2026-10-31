module "multi_instances_module" {
  source      = "./modules"
  environment = "new"
  aws_region  = "us-east-1"
  ami_id      = "ami-0c55b159cbfafe1f0"
}


