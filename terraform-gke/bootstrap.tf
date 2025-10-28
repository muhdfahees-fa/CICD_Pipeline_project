

###########################
# Core APIs to enable (for_each)
###########################
locals {
  core_apis = [
    "cloudresourcemanager.googleapis.com",
    "iam.googleapis.com",
    "serviceusage.googleapis.com"
  ]

  required_apis = [
    "compute.googleapis.com",
    "container.googleapis.com",
    "artifactregistry.googleapis.com",
    "iamcredentials.googleapis.com",
    "storage.googleapis.com",
    "monitoring.googleapis.com",
    "logging.googleapis.com"
  ]

  bootstrap_roles = [
    "roles/resourcemanager.projectIamAdmin",
    "roles/iam.serviceAccountUser",
    "roles/iam.serviceAccountAdmin",
    "roles/serviceusage.serviceUsageAdmin",
    "roles/compute.admin",
    "roles/storage.admin",
    "roles/serviceusage.serviceUsageViewer",
    "roles/serviceusage.serviceUsageConsumer",
  ]
}

# Enable core APIs (indexable by service name)
resource "google_project_service" "core_apis" {
  for_each = toset(local.core_apis)
  project  = var.gcp_project_id
  service  = each.key
  disable_on_destroy = false

  timeouts {
    create = "30m"
  }
}

# Enable the remaining required APIs (indexable)
resource "google_project_service" "all_apis" {
  for_each = toset(local.required_apis)
  project  = var.gcp_project_id
  service  = each.key
  disable_on_destroy = false

  # ensure core APIs are enabled first (especially serviceusage & cloudresourcemanager)
  depends_on = [
    google_project_service.core_apis["cloudresourcemanager.googleapis.com"],
    google_project_service.core_apis["serviceusage.googleapis.com"]
  ]

  timeouts {
    create = "30m"
  }
}
resource "google_project_iam_member" "bootstrap_roles" {
  for_each = toset(local.bootstrap_roles)

  project = var.gcp_project_id
  role    = each.key
  member  = "serviceAccount:${var.gcp_service_account_email}"

  # Ensure cloudresourcemanager & serviceusage APIs are enabled before trying to set IAM
  #depends_on = [
   # google_project_service.core_apis["cloudresourcemanager.googleapis.com"],
    #google_project_service.core_apis["serviceusage.googleapis.com"],
  #]
}

###########################
# VPC Network (depends on compute API specifically)
###########################
resource "google_compute_network" "tr_vpc" {
  name                    = "tr-automation-vpc"
  auto_create_subnetworks = false
  description             = "VPC for GKE cluster and related resources"

  # depend on compute API being enabled
  depends_on = [
    google_project_service.all_apis["compute.googleapis.com"]
  ]
}

###########################
# IP Addresses (depends on compute API)
###########################
resource "google_compute_global_address" "load_balancer_ip" {
  name = "loadbalancer-static-ip"

  depends_on = [
    google_project_service.all_apis["compute.googleapis.com"]
  ]
}

resource "google_compute_address" "load_balancer_ip_regional" {
  name   = "loadbalancer-static-ip-regional"
  region = var.gcp_region

  depends_on = [
    google_project_service.all_apis["compute.googleapis.com"]
  ]
}


