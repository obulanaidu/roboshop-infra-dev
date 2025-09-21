module "frontend" {
  #source      = "../../terraform-aws-securitygroup"
  source = "git::https://github.com/obulanaidu/terraform-aws-securitygroup.git?ref=main"
  project     = var.project
  environment = var.environment
  
  sg_name        = var.frontend_sg_name
  sg_description = var.frontend_sg_description
  vpc_id      = local.vpc_id
}

module "bastion" {
  source = "git::https://github.com/obulanaidu/terraform-aws-securitygroup.git?ref=main"
  project     = var.project
  environment = var.environment
  
  sg_name        = var.bastion_sg_name
  sg_description = var.bastion_sg_description
  vpc_id      = local.vpc_id
}

# bastion accepting connections from mt laptop as of now in realtime we give our company network cidr
resource "aws_security_group_rule" "bastion_laptop" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]  # as of now cidr
  security_group_id = module.bastion.sg_id
}  # bastion host team will mail to sg teamcreate rule and give id with port 22 enable they will export ssm parameter