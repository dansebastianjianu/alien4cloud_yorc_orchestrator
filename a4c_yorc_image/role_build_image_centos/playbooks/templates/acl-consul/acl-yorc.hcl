agent_prefix "" { policy = "write" }
key_prefix "_yorc" { policy = "write" }
key_prefix ".lock__yorc" { policy = "write" }
key_prefix ".lock_stores" { policy = "write" }
node_prefix "" { policy = "write" }
service "yorc" { policy = "write" }
session_prefix "" { policy = "write" }
key_prefix "service/yorc/plugin/config" { policy = "read" }
