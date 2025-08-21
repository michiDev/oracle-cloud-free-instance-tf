# Oracle Cloud Infrastructure (OCI) Terraform Configuration

This Terraform configuration creates a compute instance in Oracle Cloud Infrastructure (OCI) with customizable parameters.

## Features

- **Flexible Instance Configuration**: Configurable shape, CPU, memory, and storage
- **Retry Script**: Automatic retry for capacity issues

## Prerequisites

1. **Oracle Cloud Infrastructure Account**
2. **OCI API Key**: Generated from your OCI user profile
3. **Terraform**
4. **SSH Key Pair**: For instance access

## Guide
### 1. Configure Variables

Copy the example variables file and fill in your values:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your OCI configuration:

```hcl
# OCI Provider Configuration
tenancy_ocid     = "ocid1.tenancy.oc1..aaaaaaaa..."
user_ocid        = "ocid1.user.oc1..aaaaaaaa..."
private_key_path = "~/.oci/oci_api_key.pem"
fingerprint      = "xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx"
region           = "eu-frankfurt-1"

# Instance Configuration
compartment_id         = "ocid1.compartment.oc1..aaaaaaaa..."
availability_domain    = "3"
subnet_id              = "ocid1.subnet.oc1.region.aaaaaaaa..."
instance_display_name  = "my-instance"
source_image_id        = "ocid1.image.oc1.region.aaaaaaaa..."
ssh_public_key         = "ssh-rsa AAAAB3NzaC1yc2E... your-key"
```

### 2. Deployment
ARM-based instances (A1.Flex) are popular and may show "Out of host capacity" errors. Use the included retry script:

```bash
# Make script executable
chmod +x retry_terraform.sh

# Run automatic retry (attempts every 5 minutes)
./retry_terraform.sh
```

## Configuration Reference

### Required Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `tenancy_ocid` | OCI Tenancy OCID | `ocid1.tenancy.oc1..aaaaaaaa...` |
| `user_ocid` | OCI User OCID | `ocid1.user.oc1..aaaaaaaa...` |
| `fingerprint` | API Key Fingerprint | `xx:xx:xx:xx:xx:xx:xx:xx...` |
| `compartment_id` | Target Compartment OCID | `ocid1.compartment.oc1..aaaaaaaa...` |
| `subnet_id` | Target Subnet OCID | `ocid1.subnet.oc1.region.aaaaaaaa...` |
| `source_image_id` | OS Image OCID | `ocid1.image.oc1.region.aaaaaaaa...` |
| `ssh_public_key` | SSH Public Key | `ssh-rsa AAAAB3NzaC1yc2E...` |

### Optional Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `region` | `eu-frankfurt-1` | OCI Region |
| `private_key_path` | `~/.oci/oci_api_key.pem` | Path to API private key |
| `availability_domain` | `1` | Availability Domain (1, 2, or 3) |
| `instance_display_name` | `oci-instance` | Instance display name |
| `instance_shape` | `VM.Standard.A1.Flex` | Instance shape |
| `instance_ocpus` | `4` | Number of OCPUs |
| `instance_memory_gb` | `24` | Memory in GB |
| `assign_public_ip` | `true` | Assign public IP |
| `enable_monitoring` | `true` | Enable monitoring |

## Cleanup

To destroy the created resources:

```bash
terraform destroy
```
