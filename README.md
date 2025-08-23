# Local Kubernetes with Terraform + K3s

This project provisions a local Ubuntu VM with Vagrant and installs a lightweight Kubernetes cluster using K3s — all via Terraform.

## How to Run

1. Install Vagrant, VirtualBox, Terraform
2. Run `vagrant up`
3. Run `terraform apply`
4. SSH into the VM and check Kubernetes:
   ```bash
   vagrant ssh
   kubectl get nodes
   #Or: sudo kubectl get nodes
   ```

# Project main steps recap

1. Vagrant: Creates the VM
2. Terraform: Automates provisioning in VM
3. K3s: Becomes the running Kubernetes cluster inside the VM

## Project proof shots

### Original "vagrant up" ran from this Vagrantfile

![Original "vagrant up" ran from this Vagrantfile](images/original-Vagrantfile.png)

### Updated Vagrantfile with Static IP to avoid multiple host-only adapter/DHCP conflict

![Updated Vagrantfile with Static IP to avoid multiple host-only adapter/DHCP conflict](images/updated-Vagrantfile.png)

### Comments on main.tf file regarding correct IdentityFile & port after running "vagrant-ssh-config" (remove when needed before initializing Terraform)

![Comments on main.tf file regarding correct IdentityFile & port after running "vagrant-ssh-config" (remove when needed before initializing Terraform)](images/terraform-key-port-change.png)

### Terraform applied

![Terraform applied](images/terraform-apply.png)

### SSH into VM

![SSH into VM](images/vagrant-ssh.png)

### Checked Kubernetes running inside VM

![Checked Kubernetes running inside VM](images/sudo-kubectl-get-nodes.png)

### Vagrant VM destroyed confirmation

![Vagrant VM destroyed confirmation](images/Vagrant-VM-destroyed-confirmed.png)


# ✅ Project recap features

## 1. Infrastructure-as-Code with Terraform

-Defined a VM as code and used provisioners to bootstrap it.

-Showcases IaC skills and automation.

## 2. Local Cloud Environment with Vagrant + VirtualBox

-Created a disposable, reproducible Ubuntu VM.

-Avoided paid cloud services (AWS, Azure, GCP).

## 3. Kubernetes with K3s

-Installed a lightweight Kubernetes distribution inside the VM.

-Verified the cluster works with kubectl get nodes.

## 4. GitHub Project

-Committed your Terraform configs + Vagrantfile.

-Added .gitignore to keep it clean.

-Repo now published onto GitHub.

# 🐞 Issues & Fixes Recap

## SSH Key/IdentityFile issue →

-Fixed by pointing Terraform to correct Vagrant private key.

## Port mismatch (22 vs 2222) →

-Fixed by checking with vagrant ssh-config and updating Terraform.

## Permission denied on kubeconfig →

-Fixed by running sudo kubectl get nodes (or copying kubeconfig to ~/.kube/config).
