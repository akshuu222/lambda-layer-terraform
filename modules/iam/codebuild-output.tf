# output "codebuild_role_name" {
#   value = aws_iam_role_policy.attach_policy_to_codebuild_role
# }

# output "json" {
#   value = data.aws_iam_policy_document.codebuild_policy.json
# }

output "codebuild_role_arn" {
  value = aws_iam_role.codebuild_role.arn
}