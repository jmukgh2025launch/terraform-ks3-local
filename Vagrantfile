Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/focal64"
  config.vm.hostname = "k3s-master"
  config.vm.network "private_network", ip: "#insert Static IP here" #was type: "DHCP" initially
  config.vm.provider "virtualbox" do |vb|
    vb.memory = "2048"
    vb.cpus = 2
  end
end
