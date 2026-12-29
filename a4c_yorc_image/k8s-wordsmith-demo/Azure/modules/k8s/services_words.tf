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