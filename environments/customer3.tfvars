# Standard 
# 9 workspaces x
# 1 catalog    x
# 1 S3 DFBS    x
# 6 S3         x
# 9 Subnets   x
# 1 Network    x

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

##############  Harcoded for ease of creation of workspaces  #############

workspaces = [
  {
    name         = "UFY-General-dev-ws01"
    region       = "eu-west-1"
    pricing_tier = "premium"
  },
  {
    name         = "UFY-General-test-ws02"
    region       = "eu-west-1"
    pricing_tier = "premium"
  },
    {
    name         = "UFY-GenAI-prod-ws03"
    region       = "eu-west-1"
    pricing_tier = "premium"
  },
  {
    name         = "UFY-Analytics-dev-ws04"
    region       = "eu-west-1"
    pricing_tier = "premium"
  },
  {
    name         = "UFY-Analytics-test-ws05"
    region       = "eu-west-1"
    pricing_tier = "standard"
  },
    {
    name         = "UFY-Analytics-prod-ws06"
    region       = "eu-west-1"
    pricing_tier = "premium"
  },
  {
    name         = "UFY-GenAI-dev-ws07"
    region       = "eu-west-1"
    pricing_tier = "premium"
  },
  {
    name         = "UFY-GenAI-dev-ws08"
    region       = "eu-west-1"
    pricing_tier = "premium"
  },
    {
    name         = "UFY-GenAI-dev-ws09"
    region       = "eu-west-1"
    pricing_tier = "premium"
  }
]
##############  Harcoded for ease of creation of network  ###############

# Network
region      = "eu-west-1"
cidr_block  = "10.0.0.0/16"

public_subnets = {
  public-a = { cidr = "10.0.1.0/24", az = "eu-west-1a", name = "ufy-terraform-dev-subpub-1" }
  public-b = { cidr = "10.0.2.0/24", az = "eu-west-1a", name = "ufy-terraform-dev-subpub-2" }
  public-c = { cidr = "10.0.3.0/24", az = "eu-west-1b", name = "ufy-terraform-dev-subpub-3" }
  public-d = { cidr = "10.0.4.0/24", az = "eu-west-1b", name = "ufy-terraform-dev-subpub-4" }
  public-e = { cidr = "10.0.5.0/24", az = "eu-west-1c", name = "ufy-terraform-dev-subpub-5" }
  public-f = { cidr = "10.0.6.0/24", az = "eu-west-1c", name = "ufy-terraform-dev-subpub-6" }
}
private_subnets = {
  private-a = { cidr = "10.0.11.0/24", az = "eu-west-1a", name = "ufy-terraform-dev-subpri-1" }
  private-b = { cidr = "10.0.12.0/24", az = "eu-west-1b", name = "ufy-terraform-dev-subpri-2" }
  private-c = { cidr = "10.0.13.0/24", az = "eu-west-1c", name = "ufy-terraform-dev-subpri-3" }
}

##########################################################################
#########################       Tagging      #############################
##########################################################################

assume_role_policy_file = "/modules/iam2/policies/assume-role-policy.json"

##########################################################################
#########################       Storage      #############################
##########################################################################

bucket_name1            = "ufy-dbx-dev-s3-internal-1"
bucket_name2            = "ufy-dbx-dev-s3-external-2"
bucket_name3            = "ufy-dbx-dev-s3-internal-3"
bucket_name4            = "ufy-dbx-dev-s3-external-4"
bucket_name5            = "ufy-dbx-dev-s3-internal-5"
bucket_name6            = "ufy-dbx-dev-s3-external-6"


encryption_algorithm    = "AES256"  # or "aws:kms"
versioning_enabled      = false
enable_encryption       = true
force_destroy           = true

# Public access block config
block_public_acls       = true
block_public_policy     = true
ignore_public_acls      = true
restrict_public_buckets = true

tags = {
  Environment = "dev"
  Owner       = "platform-team"
  Project     = "UFY"
}



##########################################################################
########################       Databricks     ############################
##########################################################################

########################   Metastore   ########################

#metastore_name         = "my1401-unity-metastore"
metastore_storage_root = "s3://my-uc-bucket/root"
workspace_id           = "111"
default_catalog_name   = "ufy-catalog1014"
create_default_catalog = true
force_destroy1         = true

region1                  = "us-east-1"
metastore_name1          = "my1601-unity-metastore"
metastore_storage_root1  = "s3://uc2-bucket/root"
default_catalog_name1    = "ufy-catalog1014"
create_default_catalog1  = true


########################   Cluster Policies   ########################

cluster_policies = {
  "restricted-policy" = {
    description     = "Policy with fixed node type and restricted workers"
    node_type       = "i3.xlarge"
    min_workers     = 1
    max_workers     = 5
    default_workers = 2
  }

  "etl-policy" = {
    description     = "ETL policy with bigger nodes"
    node_type       = "m5.2xlarge"
    min_workers     = 2
    max_workers     = 10
    default_workers = 4
  }
}