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