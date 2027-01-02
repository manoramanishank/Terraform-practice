# Example EC2 instance (replace with yours if already existing)
resource "aws_instance" "sql_runner" {
  ami                    = "ami-03bb220679d2049ac" # Amazon Linux 2
  instance_type          = "t2.micro"
  key_name               = "my-key"                # Replace with your key pair name
  associate_public_ip_address = true

  tags = {
    Name = "SQL Runner"
  }
}


# Create the RDS instance
resource "aws_db_instance" "mysql_rds" {
  identifier              = "my-mysql-db1"
  engine                  = "mysql"
  instance_class          = "db.t3.micro"
  username                = "admin"
  password                = "Password12!"
  db_name                 = "test"
  allocated_storage       = 20
  skip_final_snapshot     = true
  publicly_accessible     = true
}

# Deploy SQL remotely using null_resource + remote-exec
resource "null_resource" "remote_sql_exec" {
  depends_on = [aws_db_instance.mysql_rds, aws_instance.sql_runner]

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("~/.ssh/my-key.pem")  # Replace with your PEM file path
    host        = aws_instance.sql_runner.public_ip
  }

  provisioner "file" {
    source      = "test.sql"
    destination = "/tmp/test.sql"
  }

  provisioner "remote-exec" {
    inline = [
      #install mysql
      "sudo yum install mariadb105-server -y",
      #mysql version
      "mysql --version",
      #excute script 
      "mysql -h ${aws_db_instance.mysql_rds.address} -u admin -pPassword12! test < /tmp/test.sql"
    ]
  }

  # triggers = {
  #   always_run = timestamp() #trigger every time apply 
  # }
   
   #if any chnages in init.sql then execute
  triggers = {
    sql_file= filemd5("test.sql")
  }
  

}




# ADD RDS creation script only accessbale interanlly si disable public access 
# Remote provisioner server also should create insame vpc 
# enable secrets fro secret manager and call secrets into RDS for this process vpc endpoint is require or nat gateway is required to access secrets to rds internall as secremanger is not in side VPC sefrvice 