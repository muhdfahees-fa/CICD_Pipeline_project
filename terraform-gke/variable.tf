variable "gcp_credentials_path" {
    description = "The path to the GCP credentials JSON file"
    type        = string
    default     = "C:/Users/FAHEES/Downloads/firm-pentameter-475405-i2-b9cacc9b6fe2.json"
  
}
variable "gcp_project_id" {
  description = "The GCP project ID"
  type        = string
  default     = "firm-pentameter-475405-i2"
}

variable "gcp_region" {
  description = "The GCP region"
  type        = string
  default     = "asia-south1"
}

variable "gcp_zone" {
  description = "The GCP zone"
  type        = string
  default     = "asia-south1-a"
}

variable "gcp_machine_type" {
  description = "The machine type"
  type        = string
  default     = "e2-medium"
}

variable "gcp_vm_name" {
  description = "The name of the VM"
  type        = string
  default     = "tr-automation-vm"
}

variable "gcp_image" {
  description = "The boot image for the VM"
  type        = string
  default     = "ubuntu-os-cloud/ubuntu-2204-lts"
}

variable "gcp_service_account_email" {
  description = "The email of the service account"
  type        = string
  default     = "terraform-sa@firm-pentameter-475405-i2.iam.gserviceaccount.com"
}
#=========================================================
#GKE cluster variables
#=========================================================
variable "gke_cluster_name" {
    description = "The name of the GKE cluster"
    type        = string
    default     = "automation-gke-cluster"
  
}
variable "gke_zone" {
    description = "The zone for the GKE cluster"
    type        = string
    default     = "asia-south1-a"
  
}
variable "gke_machine_type" {
    description = "The machine type for GKE nodes"
    type        = string
    default     = "e2-medium"
  
}
variable "gke_initial_node_count" {
    description = "The initial number of nodes in the GKE cluster"
    type        = number
    default     = 1
}
variable "gke_min_node_count" {
    description = "The minimum number of nodes in the GKE cluster"
    type        = number
    default     = 1
}
variable "gke_max_node_count" {
    description = "The maximum number of nodes in the GKE cluster"
    type        = number
    default     = 3
}   
variable "gke_disk_size_gb" {
    description = "The disk size for GKE nodes in GB"
    type        = number
    default     = 20 
}
variable "gke_network" {
    description = "The network for the GKE cluster"
    type        = string
    default     = "tr-automation-vpc"
}
variable "gke_subnetwork" {
    description = "The subnetwork for the GKE cluster"
    type        = string
    default     = "tr-automation-subnet"
}


#=========================================================
# Network variables
#=========================================================
variable "vpc_name" {
  description = "The name of the VPC"
  type        = string
  default     = "automation-vpc"
}

variable "subnet_name" {
  description = "The name of the subnet"
  type        = string
  default     = "automation-subnet-primary"
}

variable "subnet_cidr" {
  description = "The CIDR range for the primary subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "pods_cidr" {
  description = "The CIDR range for pods"
  type        = string
  default     = "10.0.2.0/24"
}

variable "services_cidr" {
  description = "The CIDR range for services"
  type        = string
  default     = "10.0.3.0/24"
}

# Add to your existing GKE variables
variable "enable_private_cluster" {
  description = "Whether to create a private GKE cluster"
  type        = bool
  default     = false
}

variable "enable_workload_identity" {
  description = "Whether to enable workload identity"
  type        = bool
  default     = true
}