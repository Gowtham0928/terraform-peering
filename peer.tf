resource "google_compute_network_peering" "set-1" {
  name = "vpc-vpc-1"
  network = google_compute_network.network.id
  peer_network = google_compute_network.network-1.id
}
resource "google_compute_network_peering" "set-2" {
  name = "vpc-1-vpc"
  network = google_compute_network.network-1.id
  peer_network = google_compute_network.network.id
}