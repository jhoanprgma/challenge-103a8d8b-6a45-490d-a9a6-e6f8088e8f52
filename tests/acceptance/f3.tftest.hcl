mock_provider "aws" {}

variables {
  project_name  = "digital-banking"
  environment   = "dev"
  owner         = "platform-team"
  vpc_id        = "vpc-12345678"
  public_subnet_ids = ["subnet-123", "subnet-456"]
  instance_type = "t3.micro"
  ami_id        = "ami-0c55b159cbfafe1f0"
  min_size      = 1
  max_size      = 3
  desired_capacity = 2
  tags          = {}
}

run "test_common_tags_applied_to_resources" {
  command = plan

  assert {
    condition     = aws_security_group.ec2_sg.tags.Environment == "dev"
    error_message = "El tag Environment no se aplicó correctamente al security group"
  }

  assert {
    condition     = aws_security_group.ec2_sg.tags.Project == "digital-banking"
    error_message = "El tag Project no se aplicó correctamente al security group"
  }

  assert {
    condition     = aws_security_group.ec2_sg.tags.Owner == "platform-team"
    error_message = "El tag Owner no se aplicó correctamente al security group"
  }

  assert {
    condition     = aws_launch_template.banking_service.tags.Environment == "dev"
    error_message = "El tag Environment no se aplicó correctamente al launch template"
  }

  assert {
    condition     = aws_autoscaling_group.banking_service.tags.Project == "digital-banking"
    error_message = "El tag Project no se aplicó correctamente al autoscaling group"
  }
}

run "test_missing_required_tag_fails" {
  command = plan

  variables {
    project_name  = "digital-banking"
    environment   = ""
    owner         = "platform-team"
    vpc_id        = "vpc-12345678"
    public_subnet_ids = ["subnet-123", "subnet-456"]
    instance_type = "t3.micro"
    ami_id        = "ami-0c55b159cbfafe1f0"
    min_size      = 1
    max_size      = 3
    desired_capacity = 2
    tags          = {}
  }

  expect_failures = [
    var.environment,
  ]
}