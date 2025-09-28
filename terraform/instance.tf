data "aws_ami" "amzn-linux-2023-ami" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*kernel-6.12-x86_64"]
  }
}

resource "aws_key_pair" "bastion_key" {
  key_name   = "bastion-key"
  public_key = file("~/.ssh/id_ed25519.pub")
}

resource "aws_instance" "bastion" {
  ami                         = data.aws_ami.amzn-linux-2023-ami.id
  instance_type               = local.vars.instance.instance_type
  subnet_id                   = aws_subnet.subnets["us-east-1a"].id
  key_name                    = aws_key_pair.bastion_key.key_name
  associate_public_ip_address = true

  # vpc_security_group_ids = 

  user_data = file("${path.module}/user-data.sh")

  tags = merge(
    local.vars.tags,
    {
      Name = "bastion-us-east-1a"
    }
  )
}