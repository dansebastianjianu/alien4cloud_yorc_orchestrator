node_prefix "" { policy = "write" }
service_prefix "" { policy = "write" }
agent_prefix "" { policy = "read" }
session_prefix "" { policy = "read" }
key "service/a4c/leader" { policy = "write" }
key_prefix "monitoring/prometheus/trigramme_mapping" { policy = "read" }
