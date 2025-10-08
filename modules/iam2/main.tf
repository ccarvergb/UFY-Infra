###################################################################
#                              IAM User                           #
###################################################################
resource "aws_iam_user" "this" {
  count = var.create_user ? 1 : 0

  name = var.user_name
  tags = var.tags
}

###################################################################
#                              IAM Role                           #
###################################################################
resource "aws_iam_role" "this" {
  count = var.create_role ? 1 : 0
  name  = "${var.user_name}-role"

  assume_role_policy = file(var.assume_role_policy_file)

  tags = var.tags
}

###################################################################
#                         Custom IAM Policies                     #
###################################################################
resource "aws_iam_policy" "custom" {
  for_each = { for idx, file in var.policy_files : idx => file }

  name   = "${var.user_name}-custom-${each.key}"
  policy = templatefile(each.value, {
    bucket_name = var.bucket_name
  })
}

###################################################################
#                         Attach Policies to Role                 #
###################################################################
resource "aws_iam_role_policy_attachment" "custom" {
  for_each   = aws_iam_policy.custom
  role       = aws_iam_role.this[0].name
  policy_arn = each.value.arn
}

###################################################################
#                 (Optional) Attach Existing Policies             #
###################################################################
resource "aws_iam_role_policy_attachment" "existing" {
  for_each   = toset(var.existing_role_policy_arns)
  role       = aws_iam_role.this[0].name
  policy_arn = each.value
}

###################################################################
#                    Attach Custom Policies to User (Optional)    #
###################################################################
resource "aws_iam_user_policy_attachment" "custom" {
  for_each = var.create_user ? aws_iam_policy.custom : {}

  user       = aws_iam_user.this[0].name
  policy_arn = each.value.arn
}

###################################################################
#                    Attach Existing Policies to User (Optional)  #
###################################################################
resource "aws_iam_user_policy_attachment" "existing" {
  for_each = var.create_user ? toset(var.existing_role_policy_arns) : []

  user       = aws_iam_user.this[0].name
  policy_arn = each.value
}