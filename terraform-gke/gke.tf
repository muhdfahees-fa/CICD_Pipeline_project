#====================================
#gke cluster
#=====================================
resource "google_container_cluster" "gke_cluster" {
    name     = var.gke_cluster_name
    location = var.gke_zone
    
    remove_default_node_pool = true
    initial_node_count = 1
    deletion_protection      = false

      network    = google_compute_network.tr_vpc.name 
      subnetwork = google_compute_subnetwork.tr_subnet.name
  
  # Explicitly set the service account for the cluster
  node_config {
    service_account = var.gcp_service_account_email
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }
    
    master_auth {
      client_certificate_config {
        issue_client_certificate = false
      }
    }
}
#separately managed node pool
resource "google_container_node_pool" "gke-cluster-node-pool" {
    name       = "gke-cluster-node-pool"
    location   = var.gke_zone
    cluster    = google_container_cluster.gke_cluster.name
    node_count = var.gke_initial_node_count

    autoscaling {
      min_node_count = var.gke_min_node_count
      max_node_count = var.gke_max_node_count
    }

    management {
      auto_repair  = true
      auto_upgrade = true
    }
    node_config {
        preemptible  = true
        machine_type = var.gke_machine_type
        disk_size_gb = var.gke_disk_size_gb
        service_account = var.gcp_service_account_email

      oauth_scopes = [
        "https://www.googleapis.com/auth/cloud-platform",
      ]

     # metadata = {
      #  enable-oslogin = "TRUE"
      #}

      labels = {
        environment = "development"
        owner       = "fahees"
      }

      tags = ["gke-node", "automation-gke"] 
    }
    }


