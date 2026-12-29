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
