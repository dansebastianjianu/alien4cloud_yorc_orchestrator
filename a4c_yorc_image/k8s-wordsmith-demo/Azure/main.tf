terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "=2.5.0"
    }
  }
}

provider "azurerm" {
  subscription_id = var.subscription_id
  client_id       = var.serviceprinciple_id
  client_secret   = var.serviceprinciple_key
  tenant_id       = var.tenant_id

  features {}
}

resource "azurerm_resource_group" "sdf-ajd-k8s-demo" {
  name     = "sdf-ajd-k8s-demo"
  location = var.location
}

resource "azurerm_kubernetes_cluster" "sdf-ajd-k8s-demo" {
  name                  = "sdf-ajd-k8s-demo"
  location              = azurerm_resource_group.sdf-ajd-k8s-demo.location
  resource_group_name   = azurerm_resource_group.sdf-ajd-k8s-demo.name
  dns_prefix            = "sdf-ajd-k8s-demo"            
  kubernetes_version    =  var.kubernetes_version
  
  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = "standard_d2ads_v5"
    type       = "VirtualMachineScaleSets"
    #os_disk_size_gb = 250
  }

  service_principal  {
    client_id = var.serviceprinciple_id
    client_secret = var.serviceprinciple_key
  }

  linux_profile {
    admin_username = "sdfuser"
    ssh_key {
        key_data = var.ssh_key
    }
  }

  network_profile {
      network_plugin = "kubenet"
      load_balancer_sku = "Standard"
  }

  addon_profile {
    aci_connector_linux {
      enabled = false
    }

    azure_policy {
      enabled = false
    }

    http_application_routing {
      enabled = false
    }

    kube_dashboard {
      enabled = false
    }

    oms_agent {
      enabled = false
    }
  }

}



#module "k8s" {
#  source                = "./modules/k8s/"
#  host                  = "${module.cluster.host}"
#  client_certificate    = "${base64decode(module.cluster.client_certificate)}"
#  client_key            = "${base64decode(module.cluster.client_key)}"
#  cluster_ca_certificate= "${base64decode(module.cluster.cluster_ca_certificate)}"
#}