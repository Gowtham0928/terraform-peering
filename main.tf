provider "google" {
  project = "sinuous-branch-467306-r8"
#   region = "us-central1"
}
resource "google_compute_network" "network" {
  name = "vpc"
  auto_create_subnetworks = "false"
}
resource "google_compute_subnetwork" "subnet" {
  name = "net"
  network = google_compute_network.network.id
  ip_cidr_range = "10.25.0.0/24"
  region = "us-central1"
}
resource "google_compute_network" "network-1" {
  name = "vpc-1"
  auto_create_subnetworks = "false"
}
resource "google_compute_subnetwork" "subnet-1" {
  name = "net-1"
  network = google_compute_network.network-1.id
  ip_cidr_range = "10.50.0.0/24"
  region = "us-west4"
}
locals {
    network ={
        network = google_compute_network.network.id
        network-1 = google_compute_network.network-1.id
    }
}
resource "google_compute_firewall" "rule-1" {
  for_each = local.network
  name = "new-rule-${each.key}"
  network = each.value
  direction = "INGRESS"
  allow {
    protocol = "all"
    #ports = ["22,80"]
  }
  source_ranges = ["0.0.0.0/0"]
  #target_tags = ["allow-ssh-http"]
}
resource "google_compute_instance" "vm1" {
  name = "sri"
  zone = "us-central1-f"
  machine_type = "e2-medium"
  boot_disk {
    initialize_params {
    #image = "ubuntu-2404-lts-amd64"
     image =  "projects/ubuntu-os-cloud/global/images/ubuntu-2504-plucky-amd64-v20250828"
    }
  }
  network_interface {
    network = google_compute_network.network.id
    subnetwork = google_compute_subnetwork.subnet.id
  }
}