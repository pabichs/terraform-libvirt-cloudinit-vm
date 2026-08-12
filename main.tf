resource "libvirt_volume" "root_volume" {
  name   = "${var.name}-root"
  pool   = var.root_volume_pool
  target = { format = { type = "qcow2" } }

  capacity      = var.root_volume_capacity
  capacity_unit = var.root_volume_capacity_unit

  backing_store = {
    path   = var.root_volume_backing_store_path
    format = { type = "qcow2" }
  }
}

resource "libvirt_volume" "additional_volumes" {
  for_each = { for d in var.additional_volumes : d.name => d }

  name          = each.value.name
  pool          = coalesce(each.value.pool, var.root_volume_pool)
  capacity      = each.value.capacity
  capacity_unit = each.value.capacity_unit
  target        = { format = { type = "qcow2" } }
}
resource "libvirt_cloudinit_disk" "cloudinit" {
  name           = "${var.name}-cloudinit"
  user_data      = var.cloudinit_user_data
  meta_data      = var.cloudinit_meta_data
  network_config = var.cloudinit_network_config
}

resource "libvirt_volume" "cloudinit_volume" {
  name = "${var.name}-cloudinit"
  pool = coalesce(var.cloudinit_pool, var.root_volume_pool)

  create = { content = { url = libvirt_cloudinit_disk.cloudinit.path } }
}

resource "libvirt_domain" "this" {
  name        = var.name
  title       = var.title
  description = var.description

  running   = var.running
  autostart = var.autostart

  memory      = var.memory
  memory_unit = var.memory_unit
  vcpu        = var.vcpu
  type        = "kvm"

  # Boot configuration
  os = {
    type         = "hvm"
    type_arch    = "x86_64"
    type_machine = "q35"
  }

  features = {
    acpi = var.features_acpi
    apic = var.features_apic
  }

  cpu = {
    mode = "host-passthrough"
  }

  devices = {
    channels = [
      {
        source = { unix = {} }
        target = { virt_io = { name = "org.qemu.guest_agent.0" } }
      }
    ]
    disks = concat(
      # Main system disk
      [{
        source = {
          volume = {
            pool   = libvirt_volume.root_volume.pool
            volume = libvirt_volume.root_volume.name
          }
        }
        target = {
          bus = "virtio"
          dev = "vda"
        }
        driver = {
          name    = "qemu"
          type    = "qcow2"
          discard = "unmap"
        }
      }],
      # Cloud-init config disk
      [{
        device = "cdrom"
        source = {
          volume = {
            pool   = libvirt_volume.cloudinit_volume.pool
            volume = libvirt_volume.cloudinit_volume.name
          }
        }
        driver = {
          name = "qemu"
          type = "raw"
        }
        target = {
          bus = "sata"
          dev = "sda"
        }
      }],
      [for i, disk in var.additional_volumes : {
        source = {
          volume = {
            pool   = libvirt_volume.additional_volumes[disk.name].pool
            volume = libvirt_volume.additional_volumes[disk.name].name
          }
        }
        target = {
          bus = "virtio"
          dev = "vd${substr("bcdefghijklmnopqrstuvwxyz", i, 1)}"
        }
      }]
    )

    interfaces = [
      {
        type   = "bridge"
        model  = { type = "virtio" }
        source = { bridge = { bridge = var.network_bridge } }
      }
    ]

    graphics = [
      {
        vnc = {
          auto_port = true
          listen    = "127.0.0.1"
        }
      }
    ]
  }
}
