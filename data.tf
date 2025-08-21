# Data sources for dynamic lookups

# Get all availability domains in the tenancy
data "oci_identity_availability_domains" "ads" {
  compartment_id = var.tenancy_ocid
}

# Local values for computed configurations
locals {
  # Convert availability domain number to actual AD name
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[var.availability_domain - 1].name
}