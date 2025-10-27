#==========================================================
#compute
#=========================================================

#create compute instance
resource "google_compute_instance" "vm_instance" {
  name         = var.gcp_vm_name
  machine_type = var.gcp_machine_type
  zone         = var.gcp_zone

  boot_disk {
    initialize_params {
      image = var.gcp_image
    }
  }

  network_interface {
    network    = google_compute_network.tr_vpc.self_link
    subnetwork = google_compute_subnetwork.tr_subnet.self_link

    access_config {
      // Ephemeral public IP
    }
  }

  service_account {
    email  = var.gcp_service_account_email
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }
  tags = ["terraform", "automation-vm", "ssh-enabled"]
  
  metadata = {
    enable-oslogin = "TRUE"
  }
  labels = {
    environment = "development"
    owner       = "fahees"
  }
}