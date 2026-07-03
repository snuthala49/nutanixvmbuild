provider "nutanix" {
  endpoint     = var.nutanix_endpoint
  port         = var.nutanix_port
  insecure     = var.nutanix_insecure
  wait_timeout = var.nutanix_wait_timeout

  username = var.nutanix_username
  password = var.nutanix_password
  api_key  = var.nutanix_api_key
}
