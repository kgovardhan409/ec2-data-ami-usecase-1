
data "aws_ami" "linux_ami" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

data "aws_key_pair" "key" {
  key_name           = "my-linux"
  include_public_key = true
}

data "aws_vpc" "myvpc" {
  id = "vpc-0777cef5b711af8f0"
}

data "aws_security_group" "my_sg" {
  filter {
    name   = "group-name"
    values = ["default"]
  }
  vpc_id = data.aws_vpc.myvpc.id
}