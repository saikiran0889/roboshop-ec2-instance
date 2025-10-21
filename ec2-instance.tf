module "catalogue" {
    source = "../terraform-aws-instance"
  ami_id = var.ami_id
  instance_type = var.instance_type
  sg_ids = var.sg_ids
  tags = {
    Name = "catalogue"
  }

}



output "public_ip" {
    value = module.catalogue.public_ip
    description = "public ipaddress"
  
}

output "private_ip" {
   value = module.catalogue.private_ip
  description = "private ipaddress"
}