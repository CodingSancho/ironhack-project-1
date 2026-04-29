resource "local_file" "ansible_ssh_config" {
  filename = "${path.module}/../ansible/ssh_config"

  content = <<-EOT
Host frontend
  HostName ${aws_eip.instance_a.public_ip}
  User ubuntu
  IdentityFile ~/.ssh/viktor-useast1-dvft.pem
  StrictHostKeyChecking no

Host backend
  HostName ${aws_instance.instance_b.private_ip}
  User ubuntu
  IdentityFile ~/.ssh/viktor-useast1-dvft.pem
  ProxyJump frontend
  StrictHostKeyChecking no

Host db
  HostName ${aws_instance.instance_c.private_ip}
  User ubuntu
  IdentityFile ~/.ssh/viktor-useast1-dvft.pem
  ProxyJump frontend
  StrictHostKeyChecking no
EOT
}

resource "local_file" "ansible_vars" {
  filename = "${path.module}/../ansible/group_vars/all/vars.yml"

  content = <<-EOT
db_host: "${aws_instance.instance_c.private_ip}"
db_user: "postgres"
db_password: "postgres"
db_name: "votes"
redis_host: "${aws_instance.instance_b.private_ip}"
EOT
}
