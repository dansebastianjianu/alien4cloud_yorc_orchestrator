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
