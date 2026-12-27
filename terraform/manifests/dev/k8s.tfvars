vm_instances = {
  "master1" = {
    name                = "dv-kube-m1"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "master"]
    target_node         = "pve1"
    vmid                = 610
    stop_on_destroy     = true
    cores               = 2
    cpu_sockets         = 1
    cpu_type            = "host"
    memory              = 4096
    balloon             = 0
    disk = [
      {
        datastore_id = "local-lvm"
        import_from  = "utils:import/AlmaLinux-9-GenericCloud-latest.x86_64.qcow2"
        interface    = "scsi0"
        size         = 50
      }
    ]
    network_bridge      = "vmbr0"
    ip_address          = "10.0.6.10/24"
    gateway             = "10.0.6.1"
    vlan_id             = 6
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
  "master2" = {
    name                = "dv-kube-m2"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "master"]
    target_node         = "pve2"
    vmid                = 611
    stop_on_destroy     = true
    cores               = 2
    cpu_sockets         = 1
    cpu_type            = "host"
    memory              = 4096
    balloon             = 0
    disk = [
      {
        datastore_id = "local-lvm"
        import_from  = "utils:import/AlmaLinux-9-GenericCloud-latest.x86_64.qcow2"
        interface    = "scsi0"
        size         = 50
      }
    ]
    network_bridge      = "vmbr0"
    ip_address          = "10.0.6.11/24"
    gateway             = "10.0.6.1"
    vlan_id             = 6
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
  "master3" = {
    name                = "dv-kube-m3"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "master"]
    target_node         = "pve0"
    vmid                = 612
    stop_on_destroy     = true
    cores               = 2
    cpu_sockets         = 1
    cpu_type            = "host"
    memory              = 4096
    balloon             = 0
    disk = [
      {
        datastore_id = "local-lvm"
        import_from  = "utils:import/AlmaLinux-9-GenericCloud-latest.x86_64.qcow2"
        interface    = "scsi0"
        size         = 50
      }
    ]
    network_bridge      = "vmbr0"
    ip_address          = "10.0.6.12/24"
    gateway             = "10.0.6.1"
    vlan_id             = 6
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
  "worker1" = {
    name                = "dv-kube-w1"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "worker"]
    target_node         = "pve1"
    vmid                = 613
    stop_on_destroy     = true
    cores               = 2
    cpu_sockets         = 1
    cpu_type            = "host"
    memory              = 8192
    balloon             = 0
    disk = [
      {
        datastore_id = "local-lvm"
        import_from  = "utils:import/AlmaLinux-9-GenericCloud-latest.x86_64.qcow2"
        interface    = "scsi0"
        size         = 50
      }
    ]
    network_bridge      = "vmbr0"
    ip_address          = "10.0.6.13/24"
    gateway             = "10.0.6.1"
    vlan_id             = 6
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
  "worker2" = {
    name                = "dv-kube-w2"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "worker"]
    target_node         = "pve2"
    vmid                = 614
    stop_on_destroy     = true
    cores               = 2
    cpu_sockets         = 1
    cpu_type            = "host"
    memory              = 8192
    balloon             = 0
    disk = [
      {
        datastore_id = "local-lvm"
        import_from  = "utils:import/AlmaLinux-9-GenericCloud-latest.x86_64.qcow2"
        interface    = "scsi0"
        size         = 50
      }
    ]
    network_bridge      = "vmbr0"
    ip_address          = "10.0.6.14/24"
    gateway             = "10.0.6.1"
    vlan_id             = 6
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
  "worker3" = {
    name                = "dv-kube-w3"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "worker"]
    target_node         = "pve0"
    vmid                = 615
    stop_on_destroy     = true
    cores               = 2
    cpu_sockets         = 1
    cpu_type            = "host"
    memory              = 8192
    balloon             = 0
    disk = [
      {
        datastore_id = "local-lvm"
        import_from  = "utils:import/AlmaLinux-9-GenericCloud-latest.x86_64.qcow2"
        interface    = "scsi0"
        size         = 50
      }
    ]
    network_bridge      = "vmbr0"
    ip_address          = "10.0.6.15/24"
    gateway             = "10.0.6.1"
    vlan_id             = 6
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