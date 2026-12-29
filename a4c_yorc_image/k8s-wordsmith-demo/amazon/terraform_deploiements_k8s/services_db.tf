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