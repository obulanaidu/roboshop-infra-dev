locals {
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    ami_id = data.aws_ssm_parameter.joindevops_id.value
    private_subnet_id = split("," , data.aws_ssm_parameter.private_subnet_ids.value)[0]
    catalogue_sg_id = data.aws_ssm_parameter.catalogue_sg_id.value  
    
    
    common_tags = {
    Project = var.project
    environment = var.environment
    Terraform = "true"
    }

}