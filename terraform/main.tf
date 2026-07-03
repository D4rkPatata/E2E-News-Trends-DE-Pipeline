terraform{
    required_providers {
        google = {
            source  = "hashicorp/google"
            version = "~> 5.0"
        }
    }
}

provider "google" {
    project = var.project_id
    region  = var.region
}

resource "google_project_service" "apis_enable"{
    for_each = toset([
        "pubsub.googleapis.com",
        "bigquery.googleapis.com",
        "run.googleapis.com",
        "dataflow.googleapis.com",
        "cloudscheduler.googleapis.com",
        "artifactregistry.googleapis.com",
        "composer.googleapis.com",
        "storage.googleapis.com",
        "secretmanager.googleapis.com"
    ])

    service = each.value
    disable_on_destroy = false
}

