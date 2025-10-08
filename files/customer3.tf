######################################################### WS
module "workspaces" {
  source            = "./modules/dbx_workspace"
  
  account_id        = var.databricks_account_id
  credential_name   = "${var.full_pfx}-credentials"
  bucket_name       = module.dbfsroot.bucket_name
  aws_iam_role      = module.iam.iam_role_arn
  workspaces        = var.workspaces

  vpc_name          = module.vpc.vpc_name
  vpc_id            = module.vpc.vpc_id
  subnet_ids        = module.vpc.private_subnet_ids
  security_group_id = module.sg.bastion_id

  providers = {
    databricks = databricks.account
  }
}

######################################################### MS

module "unity_catalog" {
  source    = "./modules/dbx_metastore"

 # pass the providers explicitly
  providers = {
    databricks.account = databricks.account
  }
  
  region                 = var.region
  metastore_name         = "${var.full_pfx}-metastore"
  metastore_storage_root = "s3://${module.dbfsroot.bucket_name}"
  workspace_id           = module.workspaces.first_workspace_id
  default_catalog_name   = var.default_catalog_name
  create_default_catalog = var.create_default_catalog
  force_destroy          = var.force_destroy1

    # skip workspace assignment
  create_assignment     = true
}

######################################################### IAM
module "iam" {
  source                    = "./modules/iam2"

  account_id                = var.databricks_account_id
  user_name                 = "${var.full_pfx}-cross-account"
  bucket_name               = module.dbfsroot.bucket_name
  create_role               = var.function1
  create_user               = var.function2
  assume_role_policy_file   = var.assume_role_policy_file
  
  policy_files = [
  "${path.module}/modules/iam2/policies/s3_access.json.tpl",
  "${path.module}/modules/iam2/policies/global.json.tpl",]
  
  existing_role_policy_arns     = []

tags = {
  
  Company     = "ufy"
  Environment = "dev"
  Project     = "terraform"
  }
}

#------------- Could clean up policy policy files to tfvars. 
#------------- Tags
######################################################### S3
module "dbfsroot" {
  source                   = "./modules/s3"

  bucket_name              = "${var.full_pfx}-dbfs01"
  versioning_enabled       = var.versioning_enabled
  enable_encryption        = var.enable_encryption
  encryption_algorithm     = var.encryption_algorithm
  force_destroy            = var.force_destroy

  block_public_acls        = var.block_public_acls
  block_public_policy      = var.block_public_policy
  ignore_public_acls       = var.ignore_public_acls
  restrict_public_buckets  = var.restrict_public_buckets
  #depends_on              = [aws_s3_bucket.this]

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
########               Endpoint Private Links              ########
###################################################################

# S3 Gateway endpoint
module "s3_endpoint" {
  source          = "./modules/vpc_endpoint"
  vpc_id          = module.vpc.vpc_id
  endpoint_type   = "Gateway"
  service_name    = "com.amazonaws.eu-west-1.s3"
  route_table_ids = module.vpc.private_route_table_ids
  name            = "${var.full_pfx}-s3-gateway"
  enable          = true
  tags            = var.tags
}



###################################################################
########                   S3  external                    ########
###################################################################

module "s3access1" {
  source = "./modules/s3"

  bucket_name              = var.bucket_name1
  versioning_enabled       = var.versioning_enabled
  enable_encryption        = var.enable_encryption
  encryption_algorithm     = var.encryption_algorithm
  force_destroy            = var.force_destroy

  block_public_acls        = var.block_public_acls
  block_public_policy      = var.block_public_policy
  ignore_public_acls       = var.ignore_public_acls
  restrict_public_buckets  = var.restrict_public_buckets
  #depends_on              = [aws_s3_bucket.this]

  tags                     = var.tags
}

###################################################################


module "s3access2" {
  source = "./modules/s3"

  bucket_name              = var.bucket_name2
  versioning_enabled       = var.versioning_enabled
  enable_encryption        = var.enable_encryption
  encryption_algorithm     = var.encryption_algorithm
  force_destroy            = var.force_destroy

  block_public_acls        = var.block_public_acls
  block_public_policy      = var.block_public_policy
  ignore_public_acls       = var.ignore_public_acls
  restrict_public_buckets  = var.restrict_public_buckets
  #depends_on              = [aws_s3_bucket.this]

  tags                     = var.tags
}

###################################################################


module "s3access3" {
  source = "./modules/s3"

  bucket_name              = var.bucket_name3
  versioning_enabled       = var.versioning_enabled
  enable_encryption        = var.enable_encryption
  encryption_algorithm     = var.encryption_algorithm
  force_destroy            = var.force_destroy

  block_public_acls        = var.block_public_acls
  block_public_policy      = var.block_public_policy
  ignore_public_acls       = var.ignore_public_acls
  restrict_public_buckets  = var.restrict_public_buckets
  #depends_on              = [aws_s3_bucket.this]

  tags                     = var.tags
}

###################################################################


module "s3access4" {
  source = "./modules/s3"

  bucket_name              = var.bucket_name4
  versioning_enabled       = var.versioning_enabled
  enable_encryption        = var.enable_encryption
  encryption_algorithm     = var.encryption_algorithm
  force_destroy            = var.force_destroy

  block_public_acls        = var.block_public_acls
  block_public_policy      = var.block_public_policy
  ignore_public_acls       = var.ignore_public_acls
  restrict_public_buckets  = var.restrict_public_buckets
  #depends_on              = [aws_s3_bucket.this]

  tags                     = var.tags
}

###################################################################


module "s3access5" {
  source = "./modules/s3"

  bucket_name              = var.bucket_name5
  versioning_enabled       = var.versioning_enabled
  enable_encryption        = var.enable_encryption
  encryption_algorithm     = var.encryption_algorithm
  force_destroy            = var.force_destroy

  block_public_acls        = var.block_public_acls
  block_public_policy      = var.block_public_policy
  ignore_public_acls       = var.ignore_public_acls
  restrict_public_buckets  = var.restrict_public_buckets
  #depends_on              = [aws_s3_bucket.this]

  tags                     = var.tags
}

###################################################################


module "s3access6" {
  source = "./modules/s3"

  bucket_name              = var.bucket_name6
  versioning_enabled       = var.versioning_enabled
  enable_encryption        = var.enable_encryption
  encryption_algorithm     = var.encryption_algorithm
  force_destroy            = var.force_destroy

  block_public_acls        = var.block_public_acls
  block_public_policy      = var.block_public_policy
  ignore_public_acls       = var.ignore_public_acls
  restrict_public_buckets  = var.restrict_public_buckets
  #depends_on              = [aws_s3_bucket.this]

  tags                     = var.tags
}
