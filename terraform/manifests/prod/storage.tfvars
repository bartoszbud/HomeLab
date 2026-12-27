vm_instances = {
  "storage1" = {
    name                = "pr-storage1"
    description         = "Managed by Terraform"
    tags                = ["storage", "prod"]
    target_node         = "pve1"
    vmid                = 516
    stop_on_destroy     = true
    cores               = 2
    cpu_sockets         = 1
    cpu_type            = "host"
    memory              = 4096
    balloon             = 0
    disk = [
      {
        datastore_id = "local-lvm"
        import_from  = "utils:import/Rocky-10-GenericCloud-latest.x86_64.qcow2"
        interface    = "scsi0"
        size         = 20
      },
      {
        datastore_id = "local-lvm"
        interface    = "scsi1"
        size         = 50
      },
      {
        datastore_id = "local-lvm"
        interface    = "scsi2"
        size         = 50
      }
    ]
    network_bridge      = "vmbr0"
    ip_address          = "10.0.5.16/24"
    gateway             = "10.0.5.1"
    vlan_id             = 5
    dns_domain          = "lab.pl"
    dns_servers         = ["10.0.2.4", "10.0.2.5"]
    username            = "admin"
    password            = "password"
    ssh_key             = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO9WxYfOevySwCAucsTQka2aVpZtgQxA/foV9m/Hk5JZ vm"]
    os_type             = "l26"
    agent               = true
    startup_order       = 1
    startup_up_delay    = 10
    reboot_after_update = true
  }
  "storage2" = {
    name                = "pr-storage2"
    description         = "Managed by Terraform"
    tags                = ["storage", "prod"]
    target_node         = "pve2"
    vmid                = 517
    stop_on_destroy     = true
    cores               = 2
    cpu_sockets         = 1
    cpu_type            = "host"
    memory              = 4096
    balloon             = 0
    disk = [
      {
        datastore_id = "local-lvm"
        import_from  = "utils:import/Rocky-10-GenericCloud-latest.x86_64.qcow2"
        interface    = "scsi0"
        size         = 20
      },
      {
        datastore_id = "local-lvm"
        interface    = "scsi1"
        size         = 50
      },
      {
        datastore_id = "local-lvm"
        interface    = "scsi2"
        size         = 50
      }
    ]
    network_bridge      = "vmbr0"
    ip_address          = "10.0.5.17/24"
    gateway             = "10.0.5.1"
    vlan_id             = 5
    dns_domain          = "lab.pl"
    dns_servers         = ["10.0.2.4", "10.0.2.5"]
    username            = "admin"
    password            = "password"
    ssh_key             = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO9WxYfOevySwCAucsTQka2aVpZtgQxA/foV9m/Hk5JZ vm"]
    os_type             = "l26"
    agent               = true
    startup_order       = 1
    startup_up_delay    = 10
    reboot_after_update = true
  }
}