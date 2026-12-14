resource "aws_instance" "terraform_instance" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [
    aws_security_group.allow_ssh.id,
    aws_security_group.allow_http.id]
  associate_public_ip_address = true

  key_name = "iezick_nc_plus_one"

  tags = {
    Name = "iezick-terraform-instance"
  }
  

  user_data = file("user_data.sh")
  user_data_replace_on_change = true

}

output "ec2_public_ip" {
  value = aws_instance.terraform_instance.public_ip
}

