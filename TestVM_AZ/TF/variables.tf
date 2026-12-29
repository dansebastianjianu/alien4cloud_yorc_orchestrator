variable "serviceprinciple_id" {
}

variable "serviceprinciple_key" {
}

variable "tenant_id" {
}

variable "subscription_id" {
}


variable "ssh_key" {
}

variable "location" {
  default = "westeurope"
}

variable "publisher" {
  type = string
  default = "canonical"
}

variable "offer" {
  type = string
  default = "0001-com-ubuntu-server-focal"
}

variable "sku" {
  type = string
  default = "20_04-lts"
}

variable "versionImage" {
  type = string
  default = "latest"
}