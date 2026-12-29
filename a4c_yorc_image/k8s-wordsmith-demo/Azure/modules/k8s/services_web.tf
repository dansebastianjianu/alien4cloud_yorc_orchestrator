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