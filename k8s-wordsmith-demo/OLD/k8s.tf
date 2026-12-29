provider "kubernetes" {
    host                   =  var.host
    client_certificate     =  var.client_certificate
    client_key             =  var.client_key
    cluster_ca_certificate =  var.cluster_ca_certificate
}

resource "kubernetes_deployment" "db" {
  metadata {
    name = "db"
  }

  spec {
    selector {
      match_labels = {
        app = "words-db"
      }
    }

    template {
      metadata {
        labels = {
          app = "words-db"
        }
      }

      spec {
        container {
          name  = "db"
          image = "dockersamples/k8s-wordsmith-db"

          port {
            name           = "db"
            container_port = 5432
          }
        }
      }
    }
  }
}

resource "kubernetes_deployment" "web" {
  metadata {
    name = "web"
  }

  spec {
    selector {
      match_labels = {
        app = "words-web"
      }
    }

    template {
      metadata {
        labels = {
          app = "words-web"
        }
      }

      spec {
        container {
          name  = "web"
          image = "dockersamples/k8s-wordsmith-web"

          port {
            name           = "words-web"
            container_port = 80
          }
        }
      }
    }
  }
}

resource "kubernetes_deployment" "words" {
  metadata {
    name = "words"
  }

  spec {
    replicas = 5

    selector {
      match_labels = {
        app = "words-api"
      }
    }

    template {
      metadata {
        labels = {
          app = "words-api"
        }
      }

      spec {
        container {
          name  = "words"
          image = "dockersamples/k8s-wordsmith-api"

          port {
            name           = "api"
            container_port = 8080
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "db" {
  metadata {
    name = "db"

    labels = {
      app = "words-db"
    }
  }

  spec {
    port {
      port        = 5432
      target_port = "5432"
    }

    selector = {
      app = "words-db"
    }

    cluster_ip = "None"
  }
}

resource "kubernetes_service" "words" {
  metadata {
    name = "words"

    labels = {
      app = "words-api"
    }
  }

  spec {
    port {
      port        = 8080
      target_port = "8080"
    }

    selector = {
      app = "words-api"
    }

    cluster_ip = "None"
  }
}

resource "kubernetes_service" "web" {
  metadata {
    name = "web"

    labels = {
      app = "words-web"
    }
  }

  spec {
    port {
      port        = 8081
      target_port = "80"
    }

    selector = {
      app = "words-web"
    }

    type = "LoadBalancer"
  }
}