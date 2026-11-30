terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  # Configure credentials and project through your environment or gcloud.
  # Example: export GOOGLE_PROJECT="your-gcp-project-id"
  project = var.project_id
  region  = var.region
}

variable "project_id" {
  description = "GCP project ID used for the lab resources."
  type        = string
}

variable "region" {
  description = "Default GCP region for provider operations."
  type        = string
  default     = "us-central1"
}

locals {
  name_suffix = "lab"
}

resource "google_compute_network" "default" {
  name                    = "test-network-${local.name_suffix}"
  auto_create_subnetworks = true
}

resource "google_compute_firewall" "default" {
  name    = "test-firewall-${local.name_suffix}"
  network = google_compute_network.default.name

  allow {
    protocol = "icmp"
  }

  allow {
    protocol = "tcp"
    ports    = ["80", "8080", "1000-2000"]
  }

  source_tags = ["web"]
}
