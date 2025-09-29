resource "google_compute_instance" "web" {
  name         = "${var.env}-gcp-web"
  machine_type = var.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = var.image
    }
  }

  network_interface {
    network    = var.network
    subnetwork = var.subnetwork
    access_config {} # alloue une IP publique
  }

  tags = ["${var.env}-web"]
}
