# variable "serviceaccount_id" {
# }

# variable "serviceprinciple_key" {
# }

# variable "tenant_id" {
# }

# variable "subscription_id" {
# }


# variable "ssh_key" {

# }

#Bon alors on met le projet dans https://console.cloud.google.com/welcome?project=sdfajd ? 

#voir https://cloud.google.com/compute/docs/regions-zones#available pour connaitre les zones google
#ATTENTION : toutes les zones n'offrent pas tous les types de machines 
variable "location" {
  default = "europe-west9-a"
}

variable "project_id" {
  default = "sdfajd"
}


variable "region" {
  default = "europe-west9"

}