resource "aws_instance" "web" {
  ami           = var.ami_id
  instance_type = local.selected_instance_type

  tags = {
    Name = "${terraform.workspace}-web-instance"
    Env  = terraform.workspace
  }
}

locals {
  instance_type_map = {
    dev   = "t2.micro"
    stage = "t3.micro"
    prod  = "t3.small"
  }

  selected_instance_type = lookup(local.instance_type_map, terraform.workspace, "t2.micro")
}
