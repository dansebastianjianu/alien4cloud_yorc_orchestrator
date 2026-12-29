

output "cluster_ca_certificate" {
    value = google_container_cluster.primary.master_auth.0.cluster_ca_certificate
}

output "cluster_access_token" {
value = data.google_client_config.config.access_token
sensitive = true
}

output "host" {
    value = google_container_cluster.primary.endpoint
}