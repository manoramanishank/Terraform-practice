
variable "db_username" {
  default = "admin"
}

variable "db_password" {
  description = "Password for RDS"
  type        = string
  sensitive   = true
}
