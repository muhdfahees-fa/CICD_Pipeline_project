output "vm_name" {
  description = "The name of the created VM"
  value       = google_compute_instance.vm_instance.name
}

output "vm_zone" {
  description = "The zone where the VM is located"
  value       = google_compute_instance.vm_instance.zone
}

output "vm_internal_ip" {
  description = "The internal IP address of the VM"
  value       = google_compute_instance.vm_instance.network_interface[0].network_ip
}

output "vm_external_ip" {
  description = "The external IP address of the VM"
  value       = google_compute_instance.vm_instance.network_interface[0].access_config[0].nat_ip
}

output "vm_self_link" {
  description = "The self link of the VM"
  value       = google_compute_instance.vm_instance.self_link
}

#======================#
# GKE Cluster Outputs
#======================#
output "gke_cluster_name" {
  description = "The name of the GKE cluster"
  value       = google_container_cluster.gke_cluster.name
}

output "gke_cluster_location" {
  description = "The location of the GKE cluster"
  value       = google_container_cluster.gke_cluster.location
}

output "gke_cluster_endpoint" {
  description = "The endpoint for the GKE cluster"
  value       = google_container_cluster.gke_cluster.endpoint
}

output "gke_cluster_master_version" {
  description = "The Kubernetes master version"
  value       = google_container_cluster.gke_cluster.master_version
}

output "gke-node-pool-name" {
  description = "The name of the GKE node pool"
  value       = google_container_node_pool.gke-cluster-node-pool.name
}

output "gke_node_count" {
  description = "The current node count in the node pool"
  value       = google_container_node_pool.gke-cluster-node-pool.node_count
}

#======================#
# Network Outputs
#======================#
output "vpc_name" {
  description = "The name of the created VPC"
  value       = google_compute_network.tr_vpc.name
}

output "subnet_name" {
  description = "The name of the created subnet"
  value       = google_compute_subnetwork.tr_subnet.name
}

output "ingress_static_ip" {
  description = "The static IP address reserved for ingress"
  value       = google_compute_address.ingress_ip.address
}

output "load_balancer_static_ip" {
  description = "The static IP address reserved for load balancer"
  value       = google_compute_address.load_balancer_ip.address
}

#======================#
# Enhanced GKE Outputs
#======================#
output "gke_cluster_ca_certificate" {
  description = "The cluster CA certificate"
  value       = try(google_container_cluster.gke_cluster.master_auth[0].cluster_ca_certificate, "Not available")
  sensitive   = true
}

output "gke_cluster_workload_identity_config" {
  description = "Workload identity configuration"
  value       = try(google_container_cluster.gke_cluster.workload_identity_config[0].workload_pool, "Not configured")
}

# Update the node pool outputs to use the new name
output "gke_node_pool_name" {
  description = "The name of the GKE node pool"
  value       = google_container_node_pool.gke-cluster-node-pool.name
}

#======================#
# Load Balancer Outputs
#======================#
output "load_balancer_ip" {
  description = "The external IP address of the load balancer"
  value       = google_compute_address.load_balancer_ip.address
}
output "load_balancer_health_check" {
  description = "The health check endpoint"
  value       = google_compute_health_check.default.self_link
}