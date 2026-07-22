

module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  name = "single-instance"

  instance_type = "g6f.large"
  monitoring    = true
  subnet_id     = "subnet-092271acecb1e21d9"
  availability_zone = "us-east-1b"

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }

  ebs_volumes = {
    "/dev/sdf" = {
      type = "gp3"
      size = 100
    }
  }

  iam_instance_profile = "ssm-instance-profile"

}