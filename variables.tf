variable "region" {
  default = "us-east-1"
}
# ------ Project-Names--------
variable "codebuild_project_name" {
  type    = string
  default = "lambda_layer"
}
variable "pipeline_name" {
  type    = string
  default = "lambda-layer-pipeline"
}
variable "bucket_name" {
  type    = string
  default = "lambda-layer-2005577"
}
# ------ Project-Description--------
variable "codebuild_project_description" {
  type    = string
  default = "Builds lambda layer for AWS lambda so multiple lambda function can share it."
}
# ------ github-repo-info--------
variable "github_info" {
  type = object({
    repo_name = string
    branch    = string
  })
  default = {
    repo_name = "akshuu222/lambda-layer"
    branch    = "main"
  }
}

