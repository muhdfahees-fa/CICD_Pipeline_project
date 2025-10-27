#===================================
#network.tf
#=====================================
#==========================================================
# Network Configuration
#==========================================================

# Create a dedicated VPC for the cluster
resource "google_compute_network" "tr_vpc" {
  name                    = "tr-automation-vpc"
  auto_create_subnetworks = false
  description             = "VPC for GKE cluster and related resources"
}

# Create subnets
resource "google_compute_subnetwork" "tr_subnet" {
  name          = "tr-automation-subnet"
  ip_cidr_range = "10.0.1.0/24"
  region        = var.gcp_region
  network       = google_compute_network.tr_vpc.id
  
  secondary_ip_range {
    range_name    = "k8s-services-range"
    ip_cidr_range = "10.0.2.0/24"
  }
  
  secondary_ip_range {
    range_name    = "k8s-pods-range"
    ip_cidr_range = "10.0.3.0/24"
  }
}

# Firewall rule for internal communication
resource "google_compute_firewall" "internal" {
  name    = "automation-internal"
  network = google_compute_network.tr_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["0-65535"]
  }

  allow {
    protocol = "udp"
    ports    = ["0-65535"]
  }

  allow {
    protocol = "icmp"
  }

  source_ranges = ["10.0.0.0/8"]
}

# Firewall rule for SSH access
resource "google_compute_firewall" "ssh" {
  name    = "automation-ssh"
  network = google_compute_network.tr_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
}

# Firewall rule for HTTP/HTTPS access
resource "google_compute_firewall" "web" {
  name    = "automation-web"
  network = google_compute_network.tr_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443", "30000-32767"] # Include NodePort range
  }

  source_ranges = ["0.0.0.0/0"]
}