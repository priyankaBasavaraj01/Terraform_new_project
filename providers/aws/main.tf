
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  # Configure via AWS_PROFILE / AWS_* env vars or shared config
}

data "aws_caller_identity" "current" {}

# Read-only policy (minimal example; adjust per Prisma docs)
data "aws_iam_policy_document" "readonly" {
  statement {
    actions   = ["*"]
    resources = ["*"]
    effect    = "Allow"
  }
}

resource "aws_iam_policy" "prisma_readonly" {
  name        = "${var.role_name}Policy"
  description = "Read-only access for Prisma Cloud discovery (adjust per docs)"
  policy      = data.aws_iam_policy_document.readonly.json
}

data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"
    principals {
      type        = "AWS"
      identifiers = [var.prisma_aws_principal_arn]
    }
    actions = ["sts:AssumeRole"]
    condition {
      test     = "StringEquals"
      variable = "sts:ExternalId"
      values   = [var.prisma_external_id]
    }
  }
}

resource "aws_iam_role" "prisma_role" {
  name               = var.role_name
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
}
  resource "aws_iam_role_policy_attachment" "prisma_readonly" {
  role       = aws_iam_role.prisma_role.name
  policy_arn = aws_iam_policy.prisma_readonly.arn
}


output "aws_role_arn" {
  value = aws_iam_role.prisma_role.arn
}

output "aws_account_id_out" {
  value = var.aws_account_id
}
