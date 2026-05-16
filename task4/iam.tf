resource "aws_iam_group" "gorup" {
  name = "cmtr-58ir3aht-iam-group"
}

resource "aws_iam_policy" "policy" {
  name = "cmtr-58ir3aht-iam-policy"
  policy = templatefile("${path.module}/files/policy.json", {
    bucket_name = var.bucket_name
  })

  tags = {
    Project = var.project_id
  }
}


resource "aws_iam_role" "role" {
  name = "cmtr-58ir3aht-iam-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Project = var.project_id
  }
}

resource "aws_iam_role_policy_attachment" "attachment" {
  policy_arn = aws_iam_policy.policy.arn
  role       = aws_iam_role.role.name
}


resource "aws_iam_instance_profile" "ip" {
  name = "cmtr-58ir3aht-iam-instance-profile"
  role = aws_iam_role.role.name
  tags = {
    Project = var.project_id
  }
}
