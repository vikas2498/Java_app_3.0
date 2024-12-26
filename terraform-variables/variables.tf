variable "resource_group_net" {
  description = "The name of the resource group in which the network resources will be created"
  default     = "WENP-NET-RG01-TF"
}

variable "resource_group_net_location"{
    default = "West Europe"
    description = "wenp network resource location"
}

variable "resource_virtual_network_name" {
    default = "WENP-NET01-TF"
    description = "WENP vnet name"
}

variable "resource_virtual_network_address_space"{
    default = ["10.72.120.0/21"]
    description = "WENP virtual network address space"
}

variable "resource_subnet_app_name"{
    default = "wenp-snet-app-tf"
    description = "WENP app subnet name"
}

variable "resource_subnet_app_address_prefixes"{
    default = ["10.72.120.0/24"]
    description = "WENP app subnet network address Prefix"
}
variable "resource_subnet_db_name"{
    default = "wenp-snet-db-tf"
    description = "WENP db subnet name"   
}

variable "resource_subnet_db_address_prefixes"{
default = ["10.72.121.0/24"]
description = "WENP db subnet network address Prefix"
}

variable "resource_subnet-soxapp_name"{
    default = "wenp-snet-soxapp-tf"
    description = "WENP soxapp subnet name"
}

variable "resource_subnet_soxapp_address_prefixes"{
    default = ["10.72.122.0/24"]
    description = "WENP soxapp address_prefixes"
}
 
variable "resource_subnet_soxdb_name"{
    default = "wenp-snet-soxdb-tf"
    description = "WENP soxdb subnet name"
}

variable "resource_subnet_soxdb_address_prefixes"{
    default = ["10.72.123.0/24"]
    description = "WENP soxdb address_prefixes"
}

