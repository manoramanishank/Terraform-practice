variable "region"{
  description = "The AWS region to deploy resources in"
  default     = ""
  type        = string
  
}
variable "instance_type" {
  description = "The type of EC2 instance to launch"
  default     = ""
  type        = string
}
variable "ami" {
  description = "The AMI ID to use for the EC2 instance"
  default     = ""
  type        = string
}