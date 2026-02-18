provider "hcloud" {
  token = var.hcloud_token
}

resource "hcloud_server" "node" {
  count       = var.node_count
  name        = format("%s-%03d", var.cluster_name, count.index + 1)
  image       = var.image
  server_type = var.server_type
  location    = var.location
  ssh_keys    = var.ssh_key_ids

  labels = {
    project = "kuberNodeProject"
    role    = "blockchain-node"
  }
}

resource "local_file" "ansible_inventory" {
  filename = var.inventory_path
  content = templatefile("${path.module}/templates/inventory.ini.tftpl", {
    ansible_user = var.ansible_user
    nodes = [
      for server in hcloud_server.node : {
        name = server.name
        ip   = server.ipv4_address
      }
    ]
  })
}
