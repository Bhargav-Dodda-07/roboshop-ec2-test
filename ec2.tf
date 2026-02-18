module "example" {
    source = "../terraform-aws-instance"

   # ami_id = "ami-0220d79f3f480ecf5"
   # sg_ids = ["sg-0cda10cd2281e68bd"]
   # instance_type = "t3.micro"
   # tags = {
   #     Name = "module-demo"
   # }

    ami_id = var.ami_id
    instance_type = var.instance_type
    sg_ids = var.sg_ids
    tags = var.tags
}

output "pub_ip" {
    value = module.example.public_ip
}

output "priv_ip" {
    value = module.example.private_ip
}

output "id" {
    value = module.example.instance_id
}