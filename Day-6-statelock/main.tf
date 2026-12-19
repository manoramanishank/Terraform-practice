
resource "aws_vpc" "name" {
cidr_block = "10.0.0.0/16"
tags = {
    Name = "test"
}
}
resource "aws_subnet" "name" {
    vpc_id = aws_vpc.name.id
    cidr_block = "10.0.0.0/24"
}
resource "aws_subnet" "name1" {
    vpc_id = aws_vpc.name.id
    cidr_block = "10.0.1.0/24"
}
resource "aws_sns_topic" "name" {
    name = "sns-test-topic"   
}
resource aws_instance "name" {
    ami = "ami-00696a5fb98faa19a"       
    instance_type = "t2.micro"
    subnet_id = aws_subnet.name.id
}
    