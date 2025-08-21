# Output values for the created resources

output "instance_id" {
  description = "OCID of the created compute instance"
  value       = oci_core_instance.compute_instance.id
}

output "instance_public_ip" {
  description = "Public IP address of the instance (if assigned)"
  value       = oci_core_instance.compute_instance.public_ip
}

output "instance_private_ip" {
  description = "Private IP address of the instance"
  value       = oci_core_instance.compute_instance.private_ip
}

output "instance_state" {
  description = "Current state of the instance"
  value       = oci_core_instance.compute_instance.state
}

output "availability_domain" {
  description = "Availability domain where the instance was created"
  value       = oci_core_instance.compute_instance.availability_domain
}

output "ssh_connection_command" {
  description = "SSH command to connect to the instance (if public IP is assigned)"
  value       = var.assign_public_ip && oci_core_instance.compute_instance.public_ip != "" ? "ssh -i ${var.private_key_path} opc@${oci_core_instance.compute_instance.public_ip}" : "No public IP assigned"
}