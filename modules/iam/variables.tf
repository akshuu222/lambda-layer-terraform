variable "codebuild_rolename" {
  default = "RoleForCodeBuild-lambda"
}
variable "codepipeline_rolename" {
  default = "RoleForCodePipeline-lambda"
}
variable "codepipeline_s3_bucket_arn" {
  type = string
}
variable "codestarconnections_arn" {
  type = string
}
variable "ecr_registry_arn" {
  type = string
  default = "arn:aws:ecr:us-east-1:924358636787:repository/prod/node-todo"
}
