resource "aws_lb_target_group" "catalogue" {  # catalogue means pointing to targetgroup  lb - listner - rule - target grp  --
  name     = "${var.project}-${var.environment}-catalogue"  #roboshop-dev-catalogue
  port     = 80
  protocol = "HTTP"
  vpc_id   = local.vpc_id
  
  health_check {
    healthy_threshold = 3
    interval = 5 # sec
    matcher = "200-299" # succes 200
    path = /health # in all backedns all services  :8080/health for all
    port = 8080
    timeout = 2   # response in 2sec default is http
    unhealthy_threshold = 3
  }
 }

  resource "aws_instance" "catalogue" {
  ami           = local.ami_id
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.catalogue_sg_id]
  subnet_id = local.private_subnet_id
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-catalogue"
    }
  )
 }

 resource "terraform_data" "catalogue" {
  triggers_replace = [
    aws_instance.catalogue.id
  ]
  
  provisioner "file" {
    source      = "catalogue.sh"
    destination = "/tmp/catalogue.sh"
  }

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.catalogue.private_ip
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/catalogue.sh",
      "sudo sh /tmp/catalogue.sh catalogue"
    ]
  }
}

