# -*- mode: ruby -*-
Vagrant.configure("2") do |config|

  config.vm.define "debian" do |m|
    m.vm.box = "bento/debian-12"
    m.vm.hostname = "debian"
    m.vm.network "private_network", ip: "192.168.56.11"
    m.vm.provision "shell", path: "provision/common.sh"
    m.vm.provider "virtualbox" do |vb|
      vb.name = "multi-os-debian"
      vb.memory = 512
      vb.cpus = 1
      vb.linked_clone = true
    end
  end

  config.vm.define "rocky" do |m|
    m.vm.box = "bento/rockylinux-9"
    m.vm.hostname = "rocky"
    m.vm.network "private_network", ip: "192.168.56.12"
    m.vm.provision "shell", path: "provision/common.sh"
    m.vm.provider "virtualbox" do |vb|
      vb.name = "multi-os-rocky"
      vb.memory = 1024
      vb.cpus = 1
      vb.linked_clone = true
    end
  end

end