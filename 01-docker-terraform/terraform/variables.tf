variable "project" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "location" {
  type    = string
  default = "US"
}

variable "bucket_name" {
  type = string
}

variable "dataset_id" {
  type    = string
  default = "trips_data_all"
}
