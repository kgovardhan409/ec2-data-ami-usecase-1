
resource "aws_instance" "data" {
  instance_type          = "t3.micro"
  subnet_id              = "subnet-0aaeda47ba0e1165a"
  ami                    = data.aws_ami.linux_ami.id
  key_name               = data.aws_key_pair.key.key_name
  vpc_security_group_ids = [data.aws_security_group.my_sg.id]
  tags = {
    Name       = "my-ec2-data-usercase1"
    created_on = "7-April-2026"
    created_by = "Govardhan"
    BU         = "terraform"
  }
}