variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "iam_username" {
  description = "Name of the IAM user to create"
  type        = string
}

variable "policy_arn" {
  description = "ARN of the AWS managed policy to attach directly to the user"
  type        = string
}
