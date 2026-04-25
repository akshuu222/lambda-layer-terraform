module "s3" {
  source      = "./modules/s3"
  bucket_name = var.bucket_name
}

module "iam" {
  source                     = "./modules/iam"
  codepipeline_s3_bucket_arn = module.s3.bucket_arn
  codestarconnections_arn    = module.codepipeline.codestarconnections_arn
}

module "codebuild" {
  source                        = "akshuu222/codebuild/aws"
  version                       = "1.0.0"
  codebuild_service_role_arn    = module.iam.codebuild_role_arn
  codebuild_project_name        = var.codebuild_project_name
  codebuild_project_description = var.codebuild_project_description
}

module "codepipeline" {
  source                        = "akshuu222/codepipeline/aws"
  version                       = "1.0.0"
  bucket_name                   = module.s3.bucket_name
  codepipeline_service_role_arn = module.iam.codepipeline_role_arn
  codebuild_project_name        = module.codebuild.codebuild_project_name
  github_info                   = var.github_info
  pipeline_name                 = var.pipeline_name
}

