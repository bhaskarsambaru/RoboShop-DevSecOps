resource "aws_instance" "mongodb" {
  ami                    = "ami-0055977a6e828a4f4"
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.mongodb.id]

  tags = {
    Name = "roboshop-MongoDB"
  }

}