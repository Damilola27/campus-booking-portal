# One-time bootstrap: creates the Terraform state bucket and the GitHub OIDC deploy role.
# Applied manually once, because the pipeline needs these to exist before it can run.
provider "aws" {
  region = "eu-north-1"
}

resource "aws_s3_bucket" "tfstate" {
  bucket = "campus-booking-tfstate-dam123"
}

resource "aws_s3_bucket_versioning" "v" {
  bucket = aws_s3_bucket.tfstate.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "e" {
  bucket = aws_s3_bucket.tfstate.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "p" {
  bucket                  = aws_s3_bucket.tfstate.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_iam_openid_connect_provider" "github" {
  url            = "https://token.actions.githubusercontent.com"
  client_id_list = ["sts.amazonaws.com"]
}

data "aws_iam_policy_document" "trust" {
  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.github.arn]
    }
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }
    # Deploys are triggered from main, so only that branch in this repository may assume this role.
    # Accept both GitHub's legacy and immutable repository subject formats.
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:sub"
      values   = [
        "repo:Damilola27/campus-booking-portal:ref:refs/heads/main",
        "repo:Damilola27@87952205/campus-booking-portal@1475517326:ref:refs/heads/main"
      ]
    }
  }
}

resource "aws_iam_role" "gha" {
  name               = "campus-booking-gha-deploy"
  assume_role_policy = data.aws_iam_policy_document.trust.json
}

# Student project: admin access for simplicity. Production would use least privilege.
resource "aws_iam_role_policy_attachment" "admin" {
  role       = aws_iam_role.gha.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

output "role_arn" {
  value = aws_iam_role.gha.arn
}
