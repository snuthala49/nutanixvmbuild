locals {
  vm_memory_size_bytes = var.vm_memory_size_gib * 1024 * 1024 * 1024
  vm_disk_size_bytes   = var.vm_disk_size_gib * 1024 * 1024 * 1024
  has_image            = var.image_name != null && trimspace(var.image_name) != ""
}

data "nutanix_clusters_v2" "target" {
  filter = "name eq '${var.cluster_name}'"
  limit  = 1
}

data "nutanix_subnets_v2" "target" {
  filter = "name eq '${var.subnet_name}'"
  limit  = 1
}

data "nutanix_images_v2" "target" {
  count  = local.has_image ? 1 : 0
  filter = "name eq '${var.image_name}'"
  limit  = 1
}

resource "nutanix_virtual_machine_v2" "vm" {
  name                 = var.vm_name
  description          = var.vm_description
  num_sockets          = var.vm_num_sockets
  num_cores_per_socket = var.vm_num_cores_per_socket
  memory_size_bytes    = local.vm_memory_size_bytes
  power_state          = var.vm_power_state

  dynamic "disks" {
    for_each = local.has_image ? [1] : []

    content {
      disk_address {
        bus_type = "SCSI"
        index    = 0
      }

      backing_info {
        vm_disk {
          disk_size_bytes = local.vm_disk_size_bytes
          data_source {
            reference {
              image_reference {
                image_ext_id = data.nutanix_images_v2.target[0].images[0].ext_id
              }
            }
          }
        }
      }
    }
  }
}
