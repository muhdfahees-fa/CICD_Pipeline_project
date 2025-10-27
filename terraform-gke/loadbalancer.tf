#==========================================================
# Load Balancer and Ingress Resources
#==========================================================

# Reserve a static IP for the ingress controller
resource "google_compute_address" "ingress_ip" {
  name   = "ingress-static-ip"
  region = var.gcp_region
}

# Reserve a static IP for the load balancer (if needed separately)
resource "google_compute_address" "load_balancer_ip" {
  name   = "loadbalancer-static-ip"
  region = var.gcp_region
}

# Health check for backend services
resource "google_compute_health_check" "default" {
  name = "automation-health-check"

  timeout_sec        = 5
  check_interval_sec = 10

  http_health_check {
    port = 80
  }
}

#==========================================================
# Load Balancer Components 
#==========================================================

# Load Balancer Backend Service
resource "google_compute_backend_service" "default" {
  name        = "web-backend-service"
  description = "Backend service for web applications"
  protocol    = "HTTP"
  port_name   = "http"
  timeout_sec = 30

  health_checks = [google_compute_health_check.default.id]
  enable_cdn    = false
}

# URL Map - The "Traffic Router"
resource "google_compute_url_map" "default" {
  name        = "web-url-map"
  description = "URL map for routing web traffic"

  default_service = google_compute_backend_service.default.id
}

# HTTP Proxy - The "HTTP Handler"
resource "google_compute_target_http_proxy" "default" {
  name    = "http-proxy"
  url_map = google_compute_url_map.default.id
}


# HTTP Forwarding Rule - The "HTTP Door"
resource "google_compute_global_forwarding_rule" "http" {
  name       = "http-forwarding-rule"
  target     = google_compute_target_http_proxy.default.self_link
  port_range = "80"
  ip_address = google_compute_address.load_balancer_ip.address
}
