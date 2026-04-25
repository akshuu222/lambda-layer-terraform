resource "aws_iam_role" "codebuild_role" {
  name               = var.codebuild_rolename
  assume_role_policy = data.aws_iam_policy_document.codebuild_assume_role.json
}

resource "aws_iam_role_policy" "attach_policy_to_codebuild_role" {
  role   = aws_iam_role.codebuild_role.name
  policy = data.aws_iam_policy_document.codebuild_policy.json
}


