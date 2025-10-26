provider "google" {
  # Configure your credentials and region here
  # e.g. credentials = file("account.json")
  project = local.project_id
  region  = local.region
}

terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.8.0"
    }
  }
  backend "gcs" {
    bucket = "bitcoin-node-476318-tfstate-7ef865936784fa0ed607cf1a9422f0b2" # I refuse to believe this needs to be static
  }
}

resource "google_storage_bucket" "state" {
  name          = "${local.project_id}-tfstate-${random_id.bucket_prefix.hex}"
  force_destroy = false
  location      = local.region
  storage_class = "STANDARD"

  versioning {
    enabled = true
  }

  uniform_bucket_level_access = true
}

resource "random_id" "bucket_prefix" {
  byte_length = 16
}

