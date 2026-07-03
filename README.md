# Nutanix VM Provisioning with Terraform (Standardized Template)

This Terraform template creates one VM in Nutanix Prism Central using the v2 provider resources.

## VM Specification (default)

- vCPU: 1 (1 socket x 1 core)
- RAM: 4 GiB
- Disk: 50 GiB

## Requirements

- Terraform >= 1.5.0
- Nutanix Terraform Provider `nutanix/nutanix` ~> 2.4
- Nutanix Prism Central endpoint reachable from your machine
- Existing Nutanix objects:
  - Cluster name
  - Subnet name
  - Image name
- Authentication:
  - Preferred: API key (`nutanix_api_key`)
  - Alternative: username/password (`nutanix_username`, `nutanix_password`)

## Files

- `versions.tf`: Terraform and provider version requirements
- `provider.tf`: Nutanix provider configuration
- `variables.tf`: Input variables and defaults
- `main.tf`: Data lookups and VM resource
- `outputs.tf`: Useful outputs
- `terraform.tfvars.example`: Sample values

## How to use

1. Initialize values file:

```bash
cp terraform.tfvars.example terraform.tfvars
```

2. Edit `terraform.tfvars` with your real values.

3. (Optional but recommended) Export secrets via environment variables instead of writing them into files:

```bash
export NUTANIX_ENDPOINT="10.10.10.10"
export NUTANIX_API_KEY="your_api_key"
# Or use username/password:
# export NUTANIX_USERNAME="admin"
# export NUTANIX_PASSWORD="your_password"
```

4. Run Terraform:

```bash
terraform init
terraform plan
terraform apply
```

## Notes

- The template uses v2 resources (`nutanix_virtual_machine_v2`) to align with Nutanix direction toward v4 APIs.
- If your Prism Central uses trusted certificates, set `nutanix_insecure = false`.
- Keep `terraform.tfvars` out of version control because it may contain sensitive values.

## GitHub Actions Workflow

This repository includes a manual workflow at `.github/workflows/nutanix-vm-terraform.yml`.

Before Terraform runs, the workflow performs explicit Prism Central REST API sanity checks for clusters, subnets, and images using the same credential mode you selected.
It also resolves the selected cluster, subnet, and image by name and prints their Prism Central UUIDs before Terraform starts.
If `image_name` is blank, the image checks are skipped and Terraform plans a bare VM.

When you click **Run workflow**, you can pass these options:

- `cluster_name`
- `nutanix_endpoint` (Prism Central IP/FQDN)
- `subnet_name`
- `image_name` (optional; leave blank for a bare VM dry-run)
- `vm_name`
- `cpu`
- `ram_gib`
- `disk_gib`
- `nutanix_port`
- `nutanix_insecure`
- `auth_method` (`api_key` or `userpass`)
- `terraform_action` (`plan`, `apply`, or `destroy`)

### Required GitHub Secrets

Set one of these credential methods in repository secrets:

- API key mode:
  - `NUTANIX_API_KEY`
- Username/password mode:
  - `NUTANIX_USERNAME`
  - `NUTANIX_PASSWORD`

### Important State Note

For production use, configure a remote Terraform backend. GitHub-hosted runners are ephemeral, and local state on runners is not persistent between workflow runs.
