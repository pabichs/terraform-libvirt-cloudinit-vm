# terraform-libvirt-cloudinit-vm

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.10.0 |
| <a name="requirement_libvirt"></a> [libvirt](#requirement\_libvirt) | >= 0.9.8 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_libvirt"></a> [libvirt](#provider\_libvirt) | >= 0.9.8 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [libvirt_cloudinit_disk.cloudinit](https://registry.terraform.io/providers/dmacvicar/libvirt/latest/docs/resources/cloudinit_disk) | resource |
| [libvirt_domain.this](https://registry.terraform.io/providers/dmacvicar/libvirt/latest/docs/resources/domain) | resource |
| [libvirt_volume.additional_volumes](https://registry.terraform.io/providers/dmacvicar/libvirt/latest/docs/resources/volume) | resource |
| [libvirt_volume.cloudinit_volume](https://registry.terraform.io/providers/dmacvicar/libvirt/latest/docs/resources/volume) | resource |
| [libvirt_volume.root_volume](https://registry.terraform.io/providers/dmacvicar/libvirt/latest/docs/resources/volume) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_additional_volumes"></a> [additional\_volumes](#input\_additional\_volumes) | n/a | <pre>list(object({<br/>    name          = string<br/>    pool          = optional(string)<br/>    capacity      = number<br/>    capacity_unit = string<br/>  }))</pre> | `[]` | no |
| <a name="input_autostart"></a> [autostart](#input\_autostart) | Whether the virtual machine should start automatically | `bool` | `true` | no |
| <a name="input_cloudinit_meta_data"></a> [cloudinit\_meta\_data](#input\_cloudinit\_meta\_data) | The meta data for the cloud-init configuration | `string` | `null` | no |
| <a name="input_cloudinit_network_config"></a> [cloudinit\_network\_config](#input\_cloudinit\_network\_config) | The network configuration for the cloud-init configuration | `string` | `null` | no |
| <a name="input_cloudinit_pool"></a> [cloudinit\_pool](#input\_cloudinit\_pool) | The name of the libvirt storage pool to use for the cloud-init volume | `string` | `"default"` | no |
| <a name="input_cloudinit_user_data"></a> [cloudinit\_user\_data](#input\_cloudinit\_user\_data) | The user data for the cloud-init configuration | `string` | n/a | yes |
| <a name="input_description"></a> [description](#input\_description) | Description of the virtual machine | `string` | `null` | no |
| <a name="input_features_acpi"></a> [features\_acpi](#input\_features\_acpi) | Whether the virtual machine should have ACPI enabled | `bool` | `true` | no |
| <a name="input_features_apic"></a> [features\_apic](#input\_features\_apic) | n/a | `map` | `{}` | no |
| <a name="input_memory"></a> [memory](#input\_memory) | The amount of memory to allocate to the virtual machine in the specified unit | `number` | `2048` | no |
| <a name="input_memory_unit"></a> [memory\_unit](#input\_memory\_unit) | The unit of measurement for the virtual machine's memory | `string` | `"MiB"` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the virtual machine | `string` | n/a | yes |
| <a name="input_network_bridge"></a> [network\_bridge](#input\_network\_bridge) | The name of the network bridge to use | `string` | n/a | yes |
| <a name="input_root_volume_backing_store_path"></a> [root\_volume\_backing\_store\_path](#input\_root\_volume\_backing\_store\_path) | The path to the backing store for the root volume | `string` | n/a | yes |
| <a name="input_root_volume_capacity"></a> [root\_volume\_capacity](#input\_root\_volume\_capacity) | The capacity of the root volume in the specified unit | `number` | `20` | no |
| <a name="input_root_volume_capacity_unit"></a> [root\_volume\_capacity\_unit](#input\_root\_volume\_capacity\_unit) | The unit of measurement for the root volume capacity | `string` | `"GiB"` | no |
| <a name="input_root_volume_pool"></a> [root\_volume\_pool](#input\_root\_volume\_pool) | The name of the libvirt storage pool to use for the root volume | `string` | `"default"` | no |
| <a name="input_running"></a> [running](#input\_running) | Whether the virtual machine should be running | `bool` | `true` | no |
| <a name="input_title"></a> [title](#input\_title) | n/a | `string` | n/a | yes |
| <a name="input_vcpu"></a> [vcpu](#input\_vcpu) | The number of virtual CPUs to allocate to the virtual machine | `number` | `1` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->