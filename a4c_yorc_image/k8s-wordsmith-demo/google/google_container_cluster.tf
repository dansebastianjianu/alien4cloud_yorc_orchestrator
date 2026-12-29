provider "google" {
  project = var.project_id
  region  = var.region
}



# Ca on le met en commentaire mais je crois comprendre qu'il faudra comprendre comment ça marche, ça permet d'autoriser notre appli à accéder à des ressources de google 
# resource "google_service_account" "default" {
#   account_id   = var.serviceaccount_id
#   display_name = "Service Account"
# }

data "google_client_config" "config" {

}

resource "google_container_cluster" "primary" {
  name     = "sdf-ajd-k8s-demo"
  location = var.location

  # We can't create a cluster with no node pool defined, but we want to only use
  # separately managed node pools. So we create the smallest possible default
  # node pool and immediately delete it.
  remove_default_node_pool = true
  initial_node_count       = 1
}

resource "google_container_node_pool" "primary_preemptible_nodes" {
  name       = "sdf-ajd-k8s-demo-node-pool"
  location   = var.location
  cluster    = google_container_cluster.primary.name
  node_count = 1

  node_config {
    preemptible  = true

# e2-medium a priori ~= 1 vCPUs	4 GiB (source : https://gcpinstances.doit-intl.com/?selected=e2-medium)
    machine_type = "e2-medium"

    # Google recommends custom service accounts that have cloud-platform scope and permissions granted via IAM Roles.
    # service_account = google_service_account.default.email
    oauth_scopes    = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }
}