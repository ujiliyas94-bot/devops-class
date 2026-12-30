# Block 1: Creates the IAM User first
resource "aws_iam_user" "this" {
  name          = var.iam_username
  force_destroy = true
}

# Block 2: Attaches EC2 Full Access directly to the user
# Notice how ".name" links Block 2 to Block 1!
resource "aws_iam_user_policy_attachment" "ec2_access" {
  user       = aws_iam_user.this.name
  policy_arn = var.policy_arn
}

# Block 3: Generates a Console Password for the user
# Again, referencing "aws_iam_user.this.name" creates an implicit dependency
resource "aws_iam_user_login_profile" "console" {
  user                    = aws_iam_user.this.name # user = "test-ec2"
  password_reset_required = true

  lifecycle {
    ignore_changes = [password_reset_required, password_length]
  }
}

# Block 4: Grants permission to change own password on first login
resource "aws_iam_user_policy_attachment" "change_password" {
  user       = aws_iam_user.this.name
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
}