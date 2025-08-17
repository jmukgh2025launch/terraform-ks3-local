resource "null_resource" "install_k3s" {
  connection {
    type        = "ssh"
    user        = "vagrant"
    private_key = file(".vagrant/machines/default/virtualbox/private_key")
    #Change "private_key" to IdentityFile shown after running "vagrant ssh-config"
    host        = "127.0.0.1"
    port        = 2222
    #Change port to "port" shown after running "vagrant ssh-config"
  }

  provisioner "file" {
    source      = "k3s-install.sh"
    destination = "/home/vagrant/k3s-install.sh"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /home/vagrant/k3s-install.sh",
      "sudo /home/vagrant/k3s-install.sh ${var.k3s_version}"
    ]
  }
}
