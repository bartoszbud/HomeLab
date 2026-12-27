vm_instances = {
  "master1" = {
    name                = "pr-kube-m1"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "master"]
    target_node         = "pve1"
    vmid                = 810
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
    ip_address          = "10.0.8.10/24"
    gateway             = "10.0.8.1"
    vlan_id             = 8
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
    name                = "pr-kube-m2"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "master"]
    target_node         = "pve2"
    vmid                = 811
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
    ip_address          = "10.0.8.11/24"
    gateway             = "10.0.8.1"
    vlan_id             = 8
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
    name                = "pr-kube-m3"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "master"]
    target_node         = "pve0"
    vmid                = 812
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
    ip_address          = "10.0.8.12/24"
    gateway             = "10.0.8.1"
    vlan_id             = 8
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
    name                = "pr-kube-w1"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "worker"]
    target_node         = "pve1"
    vmid                = 813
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
    ip_address          = "10.0.8.13/24"
    gateway             = "10.0.8.1"
    vlan_id             = 8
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
    name                = "pr-kube-w2"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "worker"]
    target_node         = "pve2"
    vmid                = 814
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
    ip_address          = "10.0.8.14/24"
    gateway             = "10.0.8.1"
    vlan_id             = 8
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
    name                = "pr-kube-w3"
    description         = "Managed by Terraform"
    tags                = ["kubernetes", "worker"]
    target_node         = "pve0"
    vmid                = 815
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
    ip_address          = "10.0.8.15/24"
    gateway             = "10.0.8.1"
    vlan_id             = 8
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