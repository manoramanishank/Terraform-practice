module "network" {
    source = "../../module/network"
    vpc_cidr = "10.0.0.0/24"
    subnet_cidr = "10.0.0.0/24"
  
}

module "compute" {
    source = "../../module/compute"
    ami = "ami-03bb220679d2049ac"
    instance_type = "t2.micro"
    subnet_id = module.network.subnet_id
}