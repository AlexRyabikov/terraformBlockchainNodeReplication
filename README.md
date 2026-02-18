# VM Node Fleet Demo (Terraform + Ansible + Docker/systemd)

This repo is a practical starter for mass deployment of blockchain-like nodes with strict isolation:

- `1 VM = 1 public IP = 1 node`
- Terraform creates servers and writes `ansible/inventory.ini`
- Ansible installs Docker and deploys node workload
- Deployment mode can be `compose` or `systemd`

## Install On Ubuntu (Control Host)

Run this on the machine where you will execute Terraform and Ansible:

```bash
sudo apt update
sudo apt install -y gnupg software-properties-common curl wget unzip openssh-client

# Terraform (HashiCorp official repo)
wget -O- https://apt.releases.hashicorp.com/gpg | \
  gpg --dearmor | \
  sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
  sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update
sudo apt install -y terraform

# Ansible
sudo apt install -y ansible

# Verify
terraform -version
ansible --version
ssh -V
```

## Why this model

For many node networks, IP isolation matters. This pattern is usually simpler and more predictable than packing many nodes into one host.

## Project Structure

- `terraform/` - infrastructure (Hetzner Cloud example)
- `ansible/` - provisioning and deployment

## Prerequisites

- Terraform `>= 1.6`
- Ansible `>= 2.14`
- Hetzner Cloud API token
- Existing SSH key uploaded to Hetzner

## Quick Start

1. Configure Terraform vars:

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
```

2. Edit `terraform.tfvars`:

- `hcloud_token`
- `ssh_key_ids`
- optional: `node_count`, `server_type`, `location`

3. Create infrastructure:

```bash
terraform init
terraform apply
```

After apply, Terraform generates `ansible/inventory.ini`.

4. Configure Ansible vars:

```bash
cd ../ansible
cp group_vars/all.example.yml group_vars/all.yml
```

5. Run deployment:

```bash
ansible-playbook -i inventory.ini playbook.yml
```

## Modes

Set in `ansible/group_vars/all.yml`:

- `deploy_mode: compose` - container via `docker compose`
- `deploy_mode: systemd` - container managed directly by `systemd`

## Aptos installer note

If you want demo parity with legacy flow (`wget ... aptos.sh`), you can enable:

- `aptos_installer_enabled: true`
- tune `aptos_installer_command`

This runs once before container deployment. For production, prefer pinned images over `wget | bash`.

## Scale Up / Down

Change `node_count` in `terraform/terraform.tfvars`, then:

```bash
cd terraform
terraform apply
cd ../ansible
ansible-playbook -i inventory.ini playbook.yml
```
