
########              Bastions Functional                  ########
###################################################################
#
module "bastion0" {
  source             = "./modules/bastion"
  os_type            = var.bastion_os
  ami_id             = var.bastion_ami
  instance_type      = var.bastion_instance_type
  subnet_id          = module.vpc.public_subnet_ids[0]  # or [1], [2]
  security_group_ids = [module.sg.security_group_id]
  key_name           = aws_key_pair.bastion.key_name

  compute_env  = var.compute_env0
  compute_name = var.compute_name0
}


module "bastion1" {
  source             = "./modules/bastion"
  os_type            = var.bastion_os
  ami_id             = var.bastion_ami
  instance_type      = var.bastion_instance_type
  subnet_id          = module.vpc.private_subnet_ids[0]  # or [1], [2]
  security_group_ids = [module.sg.security_group_id]
  key_name           = aws_key_pair.bastion.key_name

  compute_env  = var.compute_env0
  compute_name = var.compute_name1
}


resource "aws_key_pair" "bastion" {
  key_name           = "bastion"  # this becomes the EC2 key_name
  public_key          = file(var.public_key_path) 
}

########                        Network                    ########
###################################################################
module "vpc" {
  source          = "./modules/vpc"

  vpc_name            = "${var.full_pfx}-${var.network_name_sfx}-01"
  region              = var.region
  cidr_block          = var.cidr_block
  public_subnets      = var.public_subnets
  private_subnets     = var.private_subnets
  enable_nat_gateway  = var.function2

  tags = {
  
  Company     = "ufy"
  Environment = "dev"
  Project     = "terraform"
  }
}

#------------- tags

######################################################### SG
module "sg" {
  source            = "./modules/sg"

  vpc_id            = module.vpc.vpc_id
  allowed_ssh_cidrs = ["0.0.0.0/0"]
  allowed_rdp_cidrs = ["0.0.0.0/0"]
}