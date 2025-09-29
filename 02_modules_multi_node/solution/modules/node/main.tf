# Module 'node' (AWS example)
resource "aws_instance" "node" {
  count         = var.count
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  vpc_security_group_ids = var.security_group_ids
  user_data     = var.user_data
  tags = merge({ Name = "module-node-${count.index}" }, var.tags)
}

resource "aws_ebs_volume" "data" {
  count             = var.count
  availability_zone = element(var.availability_zones, count.index % length(var.availability_zones))
  size              = var.disk_size
  tags = { Name = "node-data-${count.index}" }
}

resource "aws_volume_attachment" "attach" {
  count       = var.count
  device_name = "/dev/sdh"
  instance_id = aws_instance.node[count.index].id
  volume_id   = aws_ebs_volume.data[count.index].id
}
