provider "google" {
  project = "red-abstraction-397916"
  region  = "asia-south1"
}

resource "google_compute_instance" "vm-rachit" {
  name         = "test-vm-01"
  machine_type = "e2-micro"
  zone         = "asia-south1-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
    }
  }
  network_interface {
    network = "default"
    access_config {}
  }
}