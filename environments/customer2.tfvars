# 2 Bastions
# 1 nat      x
# 6 Subnets  x
# 1 Network  x


databricks_account_id           = ""
databricks_aws_accounts_profile = ""
workspace_token = ""


##########################################################################
########################      Functions       ############################
##########################################################################

function1 =  "true"
function2 =  "false"
    
##########################################################################
######################      Resource  Naming      ########################
##########################################################################

##############   Prefixed and Suffixed Naming of Resources   #############

# Company - Project - Environment 
full_pfx = "ufy-terraform-dev"

# Resource-specific suffixes
network_name_sfx       = "network"

##############  Harcoded for ease of creation of network  ###############

# Network
region      = "eu-west-1"
cidr_block  = "10.0.0.0/16"

public_subnets = {
  public-a = { cidr = "10.0.1.0/24", az = "eu-west-1a", name = "ufy-terraform-dev-subpub-1" }
  public-b = { cidr = "10.0.2.0/24", az = "eu-west-1b", name = "ufy-terraform-dev-subpub-2" }
  public-c = { cidr = "10.0.3.0/24", az = "eu-west-1c", name = "ufy-terraform-dev-subpub-3" }
}

private_subnets = {
  private-a = { cidr = "10.0.11.0/24", az = "eu-west-1a", name = "ufy-terraform-dev-subpri-1" }
  private-b = { cidr = "10.0.12.0/24", az = "eu-west-1b", name = "ufy-terraform-dev-subpri-2" }
  private-c = { cidr = "10.0.13.0/24", az = "eu-west-1c", name = "ufy-terraform-dev-subpri-3" }
}

##########################################################################
#########################       Compute      #############################
##########################################################################

compute_name0         = "ufy-dbx-dev-compute-bastion0"
compute_name1         = "ufy-dbx-dev-compute-bastion1"
compute_env0          = "dev"

# Bastion OS selection
bastion_os = "ubuntu"

# AMI ID for the chosen OS
bastion_ami = "ami-05d873a84ecf54310" 

# Instance size
bastion_instance_type = "t4g.micro"

# AWS EC2 key pair name
key_name = "bastion.pub"

public_key_path = "/files/bastion.pub"