#output "kube_config" {
#    value = azurerm_kubernetes_cluster.sdf-ajd-k8s-demo.kube_config_raw
#    sensitive = true
#}

output "cluster_ca_certificate" {
    value = google_container_cluster.primary.master_auth.0.cluster_ca_certificate
}

# output "client_certificate" {
#     value = google_container_cluster.primary.master_auth.0.client_certificate
# }


# output "client_key" {
#     value = google_container_cluster.primary.master_auth.0.client_key
#     sensitive = true
# }

output "token" {
value = data.google_client_config.config.access_token
sensitive = true
}

output "host" {
    value = google_container_cluster.primary.endpoint
}