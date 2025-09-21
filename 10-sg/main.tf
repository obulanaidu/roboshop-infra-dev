module "frontend"  {
    source = "../../terraform-aws-securitygroup"

    project = var.Project
    environment = var.environment
    name = var.frontend_sg_name
    description = var.frontend_sg_description

}