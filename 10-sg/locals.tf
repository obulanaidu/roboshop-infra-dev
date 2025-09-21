locals {
    common_tags = {
    Project = var.project
    environment = var.environment
    Terraform = "true"
    }

    vpc_id = data.aws_ssm_parameter.vpc_id.value
}