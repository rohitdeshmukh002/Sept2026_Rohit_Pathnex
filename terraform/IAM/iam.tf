resource "aws_iam_role" "ec2_role" {
  name         = "ec2-s3-access-role"

  assume_role_policy = jsonencode({
    Version   = "2012-10-12"

    Statement = [{
        Effect = "Allow"

        Principal = {
            Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_policy" "policy" {
  name      = "ec2-role-policy"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement =[{
        Effect = "Allow"

        Action = [
            "s3:GetObject",
            "s3:ListBucket"
        ]

        Resource = [
        "arn:aws:s3:::my-app-bucket",
        "arn:aws:s3:::my-app-bucket/*"
      ]
    }]
  })
}

resource "aws_iam_role_policy_attachment" "bind" {
  role          = aws_iam_role.ec2_role.name
  policy_arn    = aws_iam_policy.policy.arn
}

resource "aws_iam_instance_profile" "ec2_profile" {
  name = "ec2-instance-profile"
  role = aws_iam_role.ec2_role.name
}

resource "aws_instance" "app" {
  ami                  = "ami-dsakj3232dssdjkk"
  instance_type        = "t3.micro"
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name
}