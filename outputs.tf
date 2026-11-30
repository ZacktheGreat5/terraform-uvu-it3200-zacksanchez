output "vms" {
  value = {
    ubuntu = {
      name = module.ubuntu.name
      id   = module.ubuntu.instance_id
      ami  = module.ubuntu.ami_id
    }
    windows = {
      name = module.windows.name
      id   = module.windows.instance_id
      ami  = module.windows.ami_id
    }
    kali = {
      name = module.kali.name
      id   = module.kali.instance_id
      ami  = module.kali.ami_id
    }
  }
}