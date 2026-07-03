variable "region" {
    description = "The GCP region to deploy resources in."
    default     = "us-central1"
    type        = string
}

variable "project_id" {
    description = "The GCP project ID where resources will be created."
    type        = string
}