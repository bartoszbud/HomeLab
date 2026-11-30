resource "proxmox_lxc" "lxc" {
  for_each    = var.lxc_instances
  target_node = each.value.target_node
  start       = each.value.start
  onboot      = each.value.onboot
  description = each.value.description
  tags        = each.value.tags
  vmid        = each.value.vmid
  hostname    = each.value.hostname
  ostemplate  = each.value.ostemplate
  cores       = each.value.cores
  memory      = each.value.memory
  password    = each.value.password
  rootfs {
    storage = each.value.rootfs.storage
    size    = each.value.rootfs.size
  }
  dynamic "network" {
    for_each = each.value.networks
    content {
      name   = network.value.name
      bridge = network.value.bridge
      ip     = network.value.ip
      gw     = network.value.gw
      tag    = network.value.tag
    }
  }
  ssh_public_keys = each.value.ssh_public_keys
}