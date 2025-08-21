# Oracle Cloud Infrastructure Provider Variables
variable "tenancy_ocid" {
  description = "The OCID of the tenancy"
  type        = string
}

variable "user_ocid" {
  description = "The OCID of the user"
  type        = string
}

variable "private_key_path" {
  description = "Path to the private key file for OCI API authentication"
  type        = string
  default     = "~/.oci/oci_api_key.pem"
}

variable "fingerprint" {
  description = "The fingerprint of the public key"
  type        = string
}

variable "region" {
  description = "The OCI region"
  type        = string
  default     = "eu-frankfurt-1"
}

# Instance Configuration Variables
variable "compartment_id" {
  description = "The OCID of the compartment where resources will be created"
  type        = string
}

variable "availability_domain" {
  description = "The availability domain where the instance will be created"
  type        = string
  default     = "1"  # Will be converted to proper AD format
}

variable "subnet_id" {
  description = "The OCID of the subnet where the instance will be created"
  type        = string
}

variable "instance_display_name" {
  description = "Display name for the compute instance"
  type        = string
  default     = "oci-instance"
}

variable "instance_shape" {
  description = "The shape of the instance"
  type        = string
  default     = "VM.Standard.A1.Flex"
}

variable "instance_ocpus" {
  description = "Number of OCPUs for the instance"
  type        = number
  default     = 4
}

variable "instance_memory_gb" {
  description = "Amount of memory in GB for the instance"
  type        = number
  default     = 24
}

variable "source_image_id" {
  description = "The OCID of the source image for the instance"
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key for instance access"
  type        = string
}

# Optional Variables
variable "assign_public_ip" {
  description = "Whether to assign a public IP to the instance"
  type        = bool
  default     = true
}

variable "enable_monitoring" {
  description = "Whether to enable monitoring on the instance"
  type        = bool
  default     = true
}